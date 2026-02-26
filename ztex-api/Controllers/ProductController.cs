using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/products")]
[Authorize]
public class ProductController : ControllerBase
{
    private readonly ZtexScaffoldContext _db;

    public ProductController(ZtexScaffoldContext db) => _db = db;

    [HttpGet]
    public async Task<IActionResult> List(
        [FromQuery] int page = 1,
        [FromQuery] int pageSize = 20,
        [FromQuery] string? search = null,
        [FromQuery] string? category = null,
        [FromQuery] string? customerShortName = null)
    {
        var q = _db.产品表s.AsQueryable();

        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(p =>
                p.产品编号.Contains(search) ||
                (p.产品名称 != null && p.产品名称.Contains(search)) ||
                (p.中文名称 != null && p.中文名称.Contains(search)) ||
                (p.货号 != null && p.货号.Contains(search)));

        if (!string.IsNullOrWhiteSpace(category))
            q = q.Where(p => p.产品类别 == category);

        if (!string.IsNullOrWhiteSpace(customerShortName))
            q = q.Where(p => p.客户简称 == customerShortName);

        var total = await q.CountAsync();
        var items = await q
            .OrderBy(p => p.产品编号)
            .Skip((page - 1) * pageSize)
            .Take(pageSize)
            .Select(p => new {
                productNo = p.产品编号,
                productName = p.产品名称,
                chineseName = p.中文名称,
                spec = p.产品规格,
                unit = p.数量单位,
                category = p.产品类别,
                customerShortName = p.客户简称,
                itemNo = p.货号,
            })
            .ToListAsync();

        return Ok(new { items, total });
    }

    /// <summary>快速搜索，用于下拉选择器</summary>
    [HttpGet("search")]
    public async Task<IActionResult> Search(
        [FromQuery] string q = "",
        [FromQuery] string? customerShortName = null,
        [FromQuery] int limit = 30)
    {
        var query = _db.产品表s.AsQueryable();

        if (!string.IsNullOrWhiteSpace(q))
            query = query.Where(p =>
                p.产品编号.Contains(q) ||
                (p.产品名称 != null && p.产品名称.Contains(q)) ||
                (p.货号 != null && p.货号.Contains(q)));

        if (!string.IsNullOrWhiteSpace(customerShortName))
            query = query.Where(p => p.客户简称 == customerShortName);

        return Ok(await query
            .OrderBy(p => p.产品编号)
            .Take(limit)
            .Select(p => new {
                productNo = p.产品编号,
                productName = p.产品名称,
                spec = p.产品规格,
                unit = p.数量单位,
                customerShortName = p.客户简称,
                itemNo = p.货号,
            })
            .ToListAsync());
    }

    [HttpGet("{id}")]
    public async Task<IActionResult> Get(string id)
    {
        var p = await _db.产品表s.FirstOrDefaultAsync(x => x.产品编号 == id);
        if (p == null) return NotFound(new { message = "产品不存在" });
        return Ok(new {
            productNo = p.产品编号,
            productName = p.产品名称,
            chineseName = p.中文名称,
            englishName = p.英文名称,
            spec = p.产品规格,
            unit = p.数量单位,
            category = p.产品类别,
            customerShortName = p.客户简称,
            itemNo = p.货号,
            barcode = p.产品条码,
            remark = p.备注,
        });
    }
}
