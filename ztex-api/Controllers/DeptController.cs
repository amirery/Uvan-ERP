using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/depts")]
[Authorize]
public class DeptController : ControllerBase
{
    private readonly ZtexScaffoldContext _db;

    public DeptController(ZtexScaffoldContext db) => _db = db;

    [HttpGet]
    public async Task<IActionResult> List()
    {
        var depts = await _db.部门表s
            .OrderBy(d => d.部门编号)
            .Select(d => new { code = d.部门编号, name = d.部门名称 })
            .ToListAsync();
        return Ok(depts);
    }
}
