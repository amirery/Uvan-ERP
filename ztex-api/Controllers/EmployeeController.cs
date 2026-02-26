using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/employees")]
[Authorize]
public class EmployeeController : ControllerBase
{
    private readonly ZtexScaffoldContext _db;

    public EmployeeController(ZtexScaffoldContext db) => _db = db;

    [HttpGet]
    public async Task<IActionResult> List(
        [FromQuery] int page = 1,
        [FromQuery] int pageSize = 20,
        [FromQuery] string? search = null,
        [FromQuery] string? dept = null)
    {
        var q = _db.Sys员工信息表s
            .Where(e => e.删除 != true);

        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(e =>
                (e.姓名 != null && e.姓名.Contains(search)) ||
                (e.编号 != null && e.编号.Contains(search)));

        if (!string.IsNullOrWhiteSpace(dept))
            q = q.Where(e => e.所属部门 == dept);

        var total = await q.CountAsync();
        var items = await q
            .OrderBy(e => e.编号)
            .Skip((page - 1) * pageSize)
            .Take(pageSize)
            .Select(e => new {
                sysId = e.SysId,
                empNo = e.编号,
                name = e.姓名,
                dept = e.所属部门,
                gender = e.性别,
                active = e.启用,
            })
            .ToListAsync();

        return Ok(new { items, total });
    }

    /// <summary>快速搜索，用于下拉选择器（返回姓名列表）</summary>
    [HttpGet("search")]
    public async Task<IActionResult> Search([FromQuery] string q = "", [FromQuery] int limit = 30)
    {
        return Ok(await _db.Sys员工信息表s
            .Where(e => e.删除 != true && e.启用 == true &&
                (string.IsNullOrEmpty(q) ||
                 (e.姓名 != null && e.姓名.Contains(q)) ||
                 (e.编号 != null && e.编号.Contains(q))))
            .OrderBy(e => e.编号)
            .Take(limit)
            .Select(e => new { sysId = e.SysId, empNo = e.编号, name = e.姓名, dept = e.所属部门 })
            .ToListAsync());
    }
}
