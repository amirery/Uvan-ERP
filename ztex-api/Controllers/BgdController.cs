using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[Authorize]
[ApiController]
[Route("api/bgd")]
public class BgdController(BgdService svc) : ControllerBase
{
    [HttpGet]
    public async Task<IActionResult> List([FromQuery] string? search, [FromQuery] int page = 1, [FromQuery] int pageSize = 50)
    {
        var (items, total) = await svc.ListAsync(search, page, pageSize);
        return Ok(new { items, total });
    }

    [HttpGet("{no}")]
    public async Task<IActionResult> Get(string no)
    {
        var d = await svc.GetAsync(no);
        return d == null ? NotFound() : Ok(d);
    }

    [HttpPost]
    public async Task<IActionResult> Create([FromBody] SaveBgdRequest req)
    {
        var d = await svc.CreateAsync(req);
        return Ok(d);
    }

    [HttpPut("{no}")]
    public async Task<IActionResult> Update(string no, [FromBody] SaveBgdRequest req)
    {
        var d = await svc.UpdateAsync(no, req);
        return d == null ? NotFound() : Ok(d);
    }

    [HttpDelete("{no}")]
    public async Task<IActionResult> Delete(string no)
    {
        await svc.DeleteAsync(no);
        return NoContent();
    }
}
