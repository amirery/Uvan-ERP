using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/ypkfd")]
[Authorize]
public class YpkfdController : ControllerBase
{
    private readonly YpkfdService _svc;
    public YpkfdController(YpkfdService svc) => _svc = svc;

    [HttpGet]
    public async Task<IActionResult> List([FromQuery] int page = 1, [FromQuery] int pageSize = 20, [FromQuery] string? search = null)
        => Ok(await _svc.ListAsync(page, pageSize, search));

    [HttpGet("next-no")]
    public async Task<IActionResult> NextNo()
        => Ok(new { no = await _svc.GetNextNoAsync() });

    [HttpGet("{no}")]
    public async Task<IActionResult> Get(string no)
    {
        var d = await _svc.GetAsync(no);
        return d == null ? NotFound() : Ok(d);
    }

    [HttpPost]
    public async Task<IActionResult> Create([FromBody] SaveYpkfdRequest req)
        => Ok(await _svc.CreateAsync(req));

    [HttpPut("{no}")]
    public async Task<IActionResult> Update(string no, [FromBody] SaveYpkfdRequest req)
    {
        var d = await _svc.UpdateAsync(no, req);
        return d == null ? NotFound() : Ok(d);
    }

    [HttpDelete("{no}")]
    public async Task<IActionResult> Delete(string no)
    {
        var ok = await _svc.DeleteAsync(no);
        return ok ? NoContent() : NotFound();
    }
}
