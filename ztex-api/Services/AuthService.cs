using Microsoft.EntityFrameworkCore;
using Microsoft.IdentityModel.Tokens;
using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Security.Cryptography;
using System.Text;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record LoginResult(string AccessToken, string RefreshToken, UserInfo User);

public record UserInfo(
    string UserId,
    string UserName,
    string DeptCode,
    string DeptName,
    string Job,
    int ManType,
    string MenuRights,
    string BindFactory,
    string KhJcList,
    string CompanyCode
);

public class AuthService
{
    private readonly ZtexScaffoldContext _db;
    private readonly IConfiguration _config;

    public AuthService(ZtexScaffoldContext db, IConfiguration config)
    {
        _db = db;
        _config = config;
    }

    public async Task<LoginResult?> LoginAsync(string username, string password)
    {
        var user = await _db.用户表s
            .Where(u => u.编号 == username && u.状态 != "停用")
            .FirstOrDefaultAsync();

        if (user == null) return null;
        if (!VerifyPassword(password, user.密码 ?? "")) return null;

        var userInfo = MapToUserInfo(user);
        var accessToken = GenerateAccessToken(userInfo);
        var refreshToken = GenerateRefreshToken();
        return new LoginResult(accessToken, refreshToken, userInfo);
    }

    public string GenerateAccessToken(UserInfo user)
    {
        var key = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(_config["Jwt:Key"]!));
        var creds = new SigningCredentials(key, SecurityAlgorithms.HmacSha256);
        var minutes = _config.GetValue<int>("Jwt:AccessTokenMinutes", 15);

        var claims = new[]
        {
            new Claim(ClaimTypes.NameIdentifier, user.UserId),
            new Claim(ClaimTypes.Name, user.UserName),
            new Claim("dept_code", user.DeptCode),
            new Claim("dept_name", user.DeptName),
            new Claim("job", user.Job),
            new Claim("man_type", user.ManType.ToString()),
            new Claim("menu_rights", user.MenuRights),
            new Claim("bind_factory", user.BindFactory),
            new Claim("kh_jc_list", user.KhJcList),
            new Claim("company_code", user.CompanyCode),
        };

        var token = new JwtSecurityToken(
            issuer: _config["Jwt:Issuer"],
            audience: _config["Jwt:Audience"],
            claims: claims,
            expires: DateTime.UtcNow.AddMinutes(minutes),
            signingCredentials: creds);

        return new JwtSecurityTokenHandler().WriteToken(token);
    }

    public static string GenerateRefreshToken()
    {
        var bytes = new byte[64];
        RandomNumberGenerator.Fill(bytes);
        return Convert.ToBase64String(bytes);
    }

    private static bool VerifyPassword(string input, string stored)
    {
        if (string.IsNullOrEmpty(stored)) return false;
        if (stored.StartsWith("$2"))
            return BCrypt.Net.BCrypt.Verify(input, stored);
        // MD5 兼容旧 Delphi 密码格式
        var md5 = Convert.ToHexString(MD5.HashData(Encoding.UTF8.GetBytes(input))).ToLower();
        return md5 == stored.ToLower().Trim();
    }

    public static string HashPasswordBCrypt(string password) =>
        BCrypt.Net.BCrypt.HashPassword(password, 10);

    private static UserInfo MapToUserInfo(用户表 u) => new(
        UserId:      u.编号,
        UserName:    u.姓名,
        DeptCode:    u.部门编号 ?? "",
        DeptName:    u.部门名称 ?? "",
        Job:         u.职务 ?? "",
        ManType:     int.TryParse(u.人员类型, out var n) ? n : 0,
        MenuRights:  u.菜单权限 ?? "",
        BindFactory: u.所属工厂 ?? "",
        KhJcList:    u.客户列表 ?? "",
        CompanyCode: u.所属公司 ?? ""
    );
}
