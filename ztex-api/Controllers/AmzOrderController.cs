using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/amz-orders")]
[Authorize]
public class AmzOrderController : ControllerBase
{
    private readonly AmzOrderService _svc;
    public AmzOrderController(AmzOrderService svc) => _svc = svc;

    [HttpGet]
    public Task<PageResult<AmzOrderListItem>> List([FromQuery] int page = 1, [FromQuery] int pageSize = 20,
        [FromQuery] string? search = null) => _svc.ListAsync(page, pageSize, search);

    [HttpGet("{id:int}")]
    public async Task<IActionResult> Get(int id)
    {
        var d = await _svc.GetAsync(id);
        return d == null ? NotFound() : Ok(d);
    }

    [HttpPost]
    public async Task<IActionResult> Create([FromBody] SaveAmzOrderRequest req)
    {
        var id = await _svc.CreateAsync(req);
        return Ok(new { id });
    }

    [HttpPut("{id:int}")]
    public async Task<IActionResult> Update(int id, [FromBody] SaveAmzOrderRequest req)
    {
        try { await _svc.UpdateAsync(id, req); return Ok(); }
        catch (KeyNotFoundException) { return NotFound(); }
    }

    [HttpDelete("{id:int}")]
    public async Task<IActionResult> Delete(int id)
    {
        try { await _svc.DeleteAsync(id); return Ok(); }
        catch (KeyNotFoundException) { return NotFound(); }
    }
}
