using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/amz-ship")]
[Authorize]
public class AmzShipController : ControllerBase
{
    private readonly AmzShipService _svc;
    public AmzShipController(AmzShipService svc) => _svc = svc;

    [HttpGet]
    public Task<PageResult<AmzShipListItem>> List([FromQuery] int page = 1, [FromQuery] int pageSize = 20,
        [FromQuery] string? search = null) => _svc.ListAsync(page, pageSize, search);

    [HttpGet("{uuid}")]
    public async Task<IActionResult> Get(string uuid)
    {
        var d = await _svc.GetAsync(uuid);
        return d == null ? NotFound() : Ok(d);
    }

    [HttpPost]
    public async Task<IActionResult> Create([FromBody] SaveAmzShipRequest req)
    {
        var uuid = await _svc.CreateAsync(req);
        return Ok(new { uuid });
    }

    [HttpPut("{uuid}")]
    public async Task<IActionResult> Update(string uuid, [FromBody] SaveAmzShipRequest req)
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
