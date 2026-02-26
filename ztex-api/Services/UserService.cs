using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record UserListItem(
    string UserId,
    string UserName,
    string? Job,
    string? DeptCode,
    string? DeptName,
    string? Status,
    int? SeqNo
);

public record UserDetail(
    string UserId,
    string UserName,
    string? EnglishName,
    bool? Gender,
    string? DeptCode,
    string? DeptName,
    string? Email,
    string? Phone,
    string? Job,
    string? ManType,
    string? MenuRights,
    string? BtnRights,
    string? Status,
    string? BindFactory,
    string? CompanyCode,
    string? KhJcList,
    string? ApprovalManager,
    int? SeqNo
);

public record CreateUserRequest(
    string UserId,
    string UserName,
    string Password,
    string? EnglishName,
    bool? Gender,
    string? DeptCode,
    string? DeptName,
    string? Email,
    string? Phone,
    string? Job,
    string? ManType,
    string? MenuRights,
    string? BtnRights,
    string? Status,
    string? BindFactory,
    string? CompanyCode,
    string? KhJcList,
    string? ApprovalManager
);

public record UpdateUserRequest(
    string UserName,
    string? EnglishName,
    bool? Gender,
    string? DeptCode,
    string? DeptName,
    string? Email,
    string? Phone,
    string? Job,
    string? ManType,
    string? MenuRights,
    string? BtnRights,
    string? Status,
    string? BindFactory,
    string? CompanyCode,
    string? KhJcList,
    string? ApprovalManager
);

public record PageResult<T>(List<T> Items, int Total);

public class UserService
{
    private readonly ZtexScaffoldContext _db;

    public UserService(ZtexScaffoldContext db) => _db = db;

    public async Task<PageResult<UserListItem>> GetListAsync(
        int page, int pageSize, string? search, string? deptCode, string? status)
    {
        var q = _db.用户表s.AsQueryable();

        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(u => u.编号.Contains(search) || u.姓名.Contains(search));

        if (!string.IsNullOrWhiteSpace(deptCode))
            q = q.Where(u => u.部门编号 == deptCode);

        if (!string.IsNullOrWhiteSpace(status))
            q = q.Where(u => u.状态 == status);

        var total = await q.CountAsync();
        var items = await q
            .OrderBy(u => u.序号).ThenBy(u => u.编号)
            .Skip((page - 1) * pageSize)
            .Take(pageSize)
            .Select(u => new UserListItem(u.编号, u.姓名, u.职务, u.部门编号, u.部门名称, u.状态, u.序号))
            .ToListAsync();

        return new PageResult<UserListItem>(items, total);
    }

    public async Task<UserDetail?> GetByIdAsync(string userId)
    {
        var u = await _db.用户表s.FirstOrDefaultAsync(x => x.编号 == userId);
        if (u == null) return null;
        return Map(u);
    }

    public async Task<UserDetail> CreateAsync(CreateUserRequest req)
    {
        if (await _db.用户表s.AnyAsync(u => u.编号 == req.UserId))
            throw new InvalidOperationException($"用户编号 '{req.UserId}' 已存在");

        var maxSeq = await _db.用户表s.MaxAsync(u => (int?)u.序号) ?? 0;

        var user = new 用户表
        {
            编号 = req.UserId,
            姓名 = req.UserName,
            密码 = AuthService.HashPasswordBCrypt(req.Password),
            密码日期 = DateTime.Now,
            英文名 = req.EnglishName,
            性别 = req.Gender,
            部门编号 = req.DeptCode,
            部门名称 = req.DeptName,
            邮箱地址 = req.Email,
            电话 = req.Phone,
            职务 = req.Job,
            人员类型 = req.ManType,
            菜单权限 = req.MenuRights ?? "",
            按钮权限 = req.BtnRights ?? "",
            状态 = req.Status ?? "启用",
            所属工厂 = req.BindFactory,
            所属公司 = req.CompanyCode,
            客户列表 = req.KhJcList,
            审批经理 = req.ApprovalManager,
            序号 = maxSeq + 1,
            更新时间 = DateTime.Now,
        };

        _db.用户表s.Add(user);
        await _db.SaveChangesAsync();
        return Map(user);
    }

    public async Task<UserDetail> UpdateAsync(string userId, UpdateUserRequest req)
    {
        var user = await _db.用户表s.FirstOrDefaultAsync(u => u.编号 == userId)
            ?? throw new KeyNotFoundException($"用户 '{userId}' 不存在");

        user.姓名 = req.UserName;
        user.英文名 = req.EnglishName;
        user.性别 = req.Gender;
        user.部门编号 = req.DeptCode;
        user.部门名称 = req.DeptName;
        user.邮箱地址 = req.Email;
        user.电话 = req.Phone;
        user.职务 = req.Job;
        user.人员类型 = req.ManType;
        user.菜单权限 = req.MenuRights ?? "";
        user.按钮权限 = req.BtnRights ?? "";
        user.状态 = req.Status ?? "启用";
        user.所属工厂 = req.BindFactory;
        user.所属公司 = req.CompanyCode;
        user.客户列表 = req.KhJcList;
        user.审批经理 = req.ApprovalManager;
        user.更新时间 = DateTime.Now;

        await _db.SaveChangesAsync();
        return Map(user);
    }

    public async Task DeleteAsync(string userId)
    {
        var user = await _db.用户表s.FirstOrDefaultAsync(u => u.编号 == userId)
            ?? throw new KeyNotFoundException($"用户 '{userId}' 不存在");

        user.状态 = "停用";
        user.更新时间 = DateTime.Now;
        await _db.SaveChangesAsync();
    }

    public async Task ResetPasswordAsync(string userId, string newPassword)
    {
        var user = await _db.用户表s.FirstOrDefaultAsync(u => u.编号 == userId)
            ?? throw new KeyNotFoundException($"用户 '{userId}' 不存在");

        user.密码 = AuthService.HashPasswordBCrypt(newPassword);
        user.密码日期 = DateTime.Now;
        user.更新时间 = DateTime.Now;
        await _db.SaveChangesAsync();
    }

    private static UserDetail Map(用户表 u) => new(
        UserId: u.编号,
        UserName: u.姓名,
        EnglishName: u.英文名,
        Gender: u.性别,
        DeptCode: u.部门编号,
        DeptName: u.部门名称,
        Email: u.邮箱地址 ?? u.Email,
        Phone: u.电话,
        Job: u.职务,
        ManType: u.人员类型,
        MenuRights: u.菜单权限,
        BtnRights: u.按钮权限,
        Status: u.状态,
        BindFactory: u.所属工厂,
        CompanyCode: u.所属公司,
        KhJcList: u.客户列表,
        ApprovalManager: u.审批经理,
        SeqNo: u.序号
    );
}
