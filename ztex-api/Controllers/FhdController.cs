using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/fhd")]
[Authorize]
public class FhdController : ControllerBase
{
    private readonly FhdService _svc;
    public FhdController(FhdService svc) => _svc = svc;

    [HttpGet]
    public Task<PageResult<FhdListItem>> List([FromQuery] int page = 1, [FromQuery] int pageSize = 20,
        [FromQuery] string? search = null) => _svc.ListAsync(page, pageSize, search);

    [HttpGet("{id:int}")]
    public async Task<IActionResult> Get(int id)
    {
        var d = await _svc.GetAsync(id);
        return d == null ? NotFound() : Ok(d);
    }

    [HttpGet("next-no")]
    public Task<string> NextNo() => _svc.NextNoAsync();

    [HttpPost]
    public async Task<IActionResult> Create([FromBody] SaveFhdRequest req)
    {
        var id = await _svc.CreateAsync(req);
        return Ok(new { id });
    }

    [HttpPut("{id:int}")]
    public async Task<IActionResult> Update(int id, [FromBody] SaveFhdRequest req)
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
