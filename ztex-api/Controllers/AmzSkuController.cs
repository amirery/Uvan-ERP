using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/amz-sku")]
[Authorize]
public class AmzSkuController : ControllerBase
{
    private readonly AmzSkuService _svc;
    public AmzSkuController(AmzSkuService svc) => _svc = svc;

    [HttpGet]
    public Task<PageResult<AmzSkuListItem>> List([FromQuery] int page = 1, [FromQuery] int pageSize = 20,
        [FromQuery] string? search = null) => _svc.ListAsync(page, pageSize, search);

    [HttpGet("{fnsku}")]
    public async Task<IActionResult> Get(string fnsku)
    {
        var d = await _svc.GetAsync(fnsku);
        return d == null ? NotFound() : Ok(d);
    }

    [HttpPost]
    public async Task<IActionResult> Create([FromBody] CreateAmzSkuRequest req)
    {
        var fnsku = await _svc.CreateAsync(req.Fnsku, req);
        return Ok(new { fnsku });
    }

    [HttpPut("{fnsku}")]
    public async Task<IActionResult> Update(string fnsku, [FromBody] SaveAmzSkuRequest req)
    {
        try { await _svc.UpdateAsync(fnsku, req); return Ok(); }
        catch (KeyNotFoundException) { return NotFound(); }
    }

    [HttpDelete("{fnsku}")]
    public async Task<IActionResult> Delete(string fnsku)
    {
        try { await _svc.DeleteAsync(fnsku); return Ok(); }
        catch (KeyNotFoundException) { return NotFound(); }
    }
}

public record CreateAmzSkuRequest : SaveAmzSkuRequest
{
    public string Fnsku { get; init; } = "";
}
