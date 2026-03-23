using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record EmployeeListItem(string SysId, string? 编号, string? 姓名, string? 所属公司, string? 所属部门, string? 性别, DateTime? 入职日期, string? 岗位级别, bool? 启用);
public record EmployeeDetailDto(string SysId, string? 编号, string? 姓名, string? 所属公司, string? 所属部门, string? 性别, DateTime? 出生年月, string? 身份证号, string? 联系电话, string? 电子邮箱, DateTime? 入职日期, DateTime? 合同到期日期, double? 基本工资, double? 月工资, string? 岗位级别, bool? 启用);
public record SaveEmployeeRequest(string? 编号, string? 姓名, string? 所属公司, string? 所属部门, string? 性别, DateTime? 出生年月, string? 身份证号, string? 联系电话, string? 电子邮箱, DateTime? 入职日期, DateTime? 合同到期日期, double? 基本工资, double? 月工资, string? 岗位级别, bool? 启用);

public class EmployeeService
{
    private readonly ZtexScaffoldContext _db;
    public EmployeeService(ZtexScaffoldContext db) => _db = db;

    public async Task<PageResult<EmployeeListItem>> GetListAsync(int page, int pageSize, string? search)
    {
        var q = _db.Sys员工信息表s.AsNoTracking().Where(e => e.删除 != true);
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(e => (e.姓名 != null && e.姓名.Contains(search)) || (e.编号 != null && e.编号.Contains(search)) || (e.所属部门 != null && e.所属部门.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderBy(e => e.编号).Skip((page - 1) * pageSize).Take(pageSize)
            .Select(e => new EmployeeListItem(e.SysId, e.编号, e.姓名, e.所属公司, e.所属部门, e.性别, e.入职日期, e.岗位级别, e.启用))
            .ToListAsync();
        return new PageResult<EmployeeListItem>(items, total);
    }

    public async Task<EmployeeDetailDto?> GetAsync(string id)
    {
        var e = await _db.Sys员工信息表s.AsNoTracking().FirstOrDefaultAsync(x => x.SysId == id);
        if (e == null) return null;
        return new EmployeeDetailDto(e.SysId, e.编号, e.姓名, e.所属公司, e.所属部门, e.性别, e.出生年月, e.身份证号, e.联系电话, e.电子邮箱, e.入职日期, e.合同到期日期, e.基本工资, e.月工资, e.岗位级别, e.启用);
    }

    public async Task<EmployeeDetailDto> CreateAsync(SaveEmployeeRequest req)
    {
        var id = Guid.NewGuid().ToString();
        _db.Sys员工信息表s.Add(new Sys员工信息表 {
            SysId = id, 编号 = req.编号, 姓名 = req.姓名, 所属公司 = req.所属公司,
            所属部门 = req.所属部门, 性别 = req.性别, 出生年月 = req.出生年月,
            身份证号 = req.身份证号, 联系电话 = req.联系电话, 电子邮箱 = req.电子邮箱,
            入职日期 = req.入职日期, 合同到期日期 = req.合同到期日期,
            基本工资 = req.基本工资, 月工资 = req.月工资, 岗位级别 = req.岗位级别,
            启用 = req.启用 ?? true, 制表日期 = DateTime.Today,
        });
        await _db.SaveChangesAsync();
        return (await GetAsync(id))!;
    }

    public async Task<EmployeeDetailDto> UpdateAsync(string id, SaveEmployeeRequest req)
    {
        var e = await _db.Sys员工信息表s.FindAsync(id) ?? throw new KeyNotFoundException($"员工 {id} 不存在");
        e.编号 = req.编号; e.姓名 = req.姓名; e.所属公司 = req.所属公司; e.所属部门 = req.所属部门;
        e.性别 = req.性别; e.出生年月 = req.出生年月; e.身份证号 = req.身份证号;
        e.联系电话 = req.联系电话; e.电子邮箱 = req.电子邮箱; e.入职日期 = req.入职日期;
        e.合同到期日期 = req.合同到期日期; e.基本工资 = req.基本工资; e.月工资 = req.月工资;
        e.岗位级别 = req.岗位级别; e.启用 = req.启用 ?? true;
        await _db.SaveChangesAsync();
        return (await GetAsync(id))!;
    }

    public async Task DeleteAsync(string id)
    {
        var e = await _db.Sys员工信息表s.FindAsync(id) ?? throw new KeyNotFoundException($"员工 {id} 不存在");
        e.删除 = true;  // 软删除
        await _db.SaveChangesAsync();
    }
}
