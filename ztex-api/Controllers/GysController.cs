using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/gys")]
[Authorize]
public class GysController : ControllerBase
{
    private readonly GysService _svc;
    public GysController(GysService svc) => _svc = svc;

    [HttpGet]
    public async Task<IActionResult> List([FromQuery] int page = 1, [FromQuery] int pageSize = 20, [FromQuery] string? search = null)
        => Ok(await _svc.ListAsync(page, pageSize, search));

    [HttpGet("{id}")]
    public async Task<IActionResult> Get(string id)
    {
        var d = await _svc.GetAsync(id);
        return d == null ? NotFound() : Ok(d);
    }

    [HttpPost]
    public async Task<IActionResult> Create([FromBody] SaveGysRequest req)
        => Ok(await _svc.CreateAsync(req));

    [HttpPut("{id}")]
    public async Task<IActionResult> Update(string id, [FromBody] SaveGysRequest req)
    {
        var d = await _svc.UpdateAsync(id, req);
        return d == null ? NotFound() : Ok(d);
    }

    [HttpDelete("{id}")]
    public async Task<IActionResult> Delete(string id)
    {
        var ok = await _svc.DeleteAsync(id);
        return ok ? NoContent() : NotFound();
    }
}
