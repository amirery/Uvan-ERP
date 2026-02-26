using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/qc")]
[Authorize]
public class QcController : ControllerBase
{
    private readonly QcService _svc;
    public QcController(QcService svc) => _svc = svc;

    [HttpGet]
    public Task<PageResult<QcListItem>> List([FromQuery] int page = 1, [FromQuery] int pageSize = 20,
        [FromQuery] string? search = null) => _svc.ListAsync(page, pageSize, search);

    [HttpGet("{uuid}")]
    public async Task<IActionResult> Get(string uuid)
    {
        var d = await _svc.GetAsync(uuid);
        return d == null ? NotFound() : Ok(d);
    }

    [HttpPost]
    public async Task<IActionResult> Create([FromBody] SaveQcRequest req)
    {
        var uuid = await _svc.CreateAsync(req);
        return Ok(new { uuid });
    }

    [HttpPut("{uuid}")]
    public async Task<IActionResult> Update(string uuid, [FromBody] SaveQcRequest req)
    {
        try { await _svc.UpdateAsync(uuid, req); return Ok(); }
        catch (KeyNotFoundException) { return NotFound(); }
    }

    [HttpDelete("{uuid}")]
    public async Task<IActionResult> Delete(string uuid)
    {
        try { await _svc.DeleteAsync(uuid); return Ok(); }
        catch (KeyNotFoundException) { return NotFound(); }
    }
}
