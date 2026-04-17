using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/auth")]
public class AuthController : ControllerBase
{
    private readonly AuthService _auth;
    private readonly ZtexScaffoldContext _db;

    public AuthController(AuthService auth, ZtexScaffoldContext db)
    {
        _auth = auth;
        _db = db;
    }

    /// <summary>获取部门列表（公开接口，登录页使用）</summary>
    [HttpGet("depts")]
    public async Task<IActionResult> Depts()
    {
        var depts = await _db.用户表s
            .Where(u => u.状态 != "停用" && u.部门名称 != null && u.部门名称 != "")
            .Select(u => u.部门名称!)
            .Distinct()
            .OrderBy(n => n)
            .ToListAsync();
        return Ok(depts);
    }

    /// <summary>按部门获取用户列表（公开接口，登录页使用）</summary>
    [HttpGet("users")]
    public async Task<IActionResult> Users([FromQuery] string dept)
    {
        var users = await _db.用户表s
            .Where(u => u.部门名称 == dept && u.状态 != "停用")
            .OrderBy(u => u.编号)
            .Select(u => new { userId = u.编号, userName = u.姓名 })
            .ToListAsync();
        return Ok(users);
    }

    [HttpPost("login")]
    public async Task<IActionResult> Login([FromBody] LoginRequest req)
    {
        var result = await _auth.LoginAsync(req.Username, req.Password);
        if (result == null)
            return Unauthorized(new { message = "密码错误" });

        // Refresh token 存入 httpOnly cookie
        Response.Cookies.Append("refresh_token", result.RefreshToken, new CookieOptions
        {
            HttpOnly = true,
            SameSite = SameSiteMode.Strict,
            Secure = false,  // 生产环境改为 true
            Expires = DateTimeOffset.UtcNow.AddDays(7),
        });

        return Ok(new { accessToken = result.AccessToken, user = result.User });
    }

    [HttpPost("logout")]
    public IActionResult Logout()
    {
        Response.Cookies.Delete("refresh_token");
        return Ok();
    }

    [HttpGet("me")]
    [Authorize]
    public IActionResult Me()
    {
        var userId = PermissionService.GetUserId(User);
        var job = PermissionService.GetJob(User);
        return Ok(new { userId, job });
    }
}

public record LoginRequest(string Username, string Password);
