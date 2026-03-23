using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/khgz")]
[Authorize]
public class KhgzController : ControllerBase
{
    private readonly KhgzService _svc;
    public KhgzController(KhgzService svc) => _svc = svc;

    [HttpGet]
    public async Task<IActionResult> GetList([FromQuery] int page = 1, [FromQuery] int pageSize = 20,
        [FromQuery] string? search = null, [FromQuery] bool? completed = null)
        => Ok(await _svc.GetListAsync(page, pageSize, search, completed));

    [HttpGet("{uuid}")]
    public async Task<IActionResult> Get(string uuid)
    {
        var item = await _svc.GetAsync(uuid);
        return item == null ? NotFound() : Ok(item);
    }

    [HttpPost]
    public async Task<IActionResult> Create([FromBody] SaveKhgzRequest req)
    {
        var result = await _svc.CreateAsync(req);
        return CreatedAtAction(nameof(Get), new { uuid = result.Uuid }, result);
    }

    [HttpPut("{uuid}")]
    public async Task<IActionResult> Update(string uuid, [FromBody] SaveKhgzRequest req)
    {
        try { return Ok(await _svc.UpdateAsync(uuid, req)); }
        catch (KeyNotFoundException ex) { return NotFound(new { message = ex.Message }); }
    }

    [HttpDelete("{uuid}")]
    public async Task<IActionResult> Delete(string uuid)
    {
        try { await _svc.DeleteAsync(uuid); return NoContent(); }
        catch (KeyNotFoundException ex) { return NotFound(new { message = ex.Message }); }
    }
}
