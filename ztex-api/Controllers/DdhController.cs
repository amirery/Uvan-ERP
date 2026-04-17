using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[Authorize]
[ApiController]
[Route("api/ddh")]
public class DdhController(DdhService svc) : ControllerBase
{
    [HttpGet]
    public async Task<IActionResult> List(
        [FromQuery] string? search,
        [FromQuery] string? dateFrom,
        [FromQuery] string? dateTo,
        [FromQuery] int page = 1,
        [FromQuery] int pageSize = 50)
    {
        DateTime? from = DateTime.TryParse(dateFrom, out var f) ? f : null;
        DateTime? to = DateTime.TryParse(dateTo, out var t) ? t : null;
        var (items, total) = await svc.ListAsync(search, from, to, page, pageSize);
        return Ok(new { items, total });
    }

    [HttpGet("{id:int}")]
    public async Task<IActionResult> Get(int id)
    {
        var d = await svc.GetAsync(id);
        return d == null ? NotFound() : Ok(d);
    }

    [HttpPost]
    public async Task<IActionResult> Create([FromBody] SaveDdhRequest req)
    {
        var d = await svc.CreateAsync(req);
        return Ok(d);
    }

    [HttpPut("{id:int}")]
    public async Task<IActionResult> Update(int id, [FromBody] SaveDdhRequest req)
    {
        var d = await svc.UpdateAsync(id, req);
        return d == null ? NotFound() : Ok(d);
    }

    [HttpDelete("{id:int}")]
    public async Task<IActionResult> Delete(int id)
    {
        await svc.DeleteAsync(id);
        return NoContent();
    }
}
