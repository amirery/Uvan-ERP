using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/gysbj")]
[Authorize]
public class GysbjController : ControllerBase
{
    private readonly GysbjService _svc;
    public GysbjController(GysbjService svc) => _svc = svc;

    [HttpGet]
    public async Task<IActionResult> List(
        [FromQuery] int page = 1,
        [FromQuery] int pageSize = 20,
        [FromQuery] string? search = null,
        [FromQuery] bool? completed = null)
        => Ok(await _svc.GetListAsync(page, pageSize, search, completed));

    [HttpGet("next-no")]
    public async Task<IActionResult> NextNo()
        => Ok(new { no = await _svc.GetNextNoAsync() });

    [HttpGet("{no}")]
    public async Task<IActionResult> Get(string no)
    {
        var result = await _svc.GetAsync(no);
        return result == null ? NotFound() : Ok(result);
    }

    [HttpPost]
    public async Task<IActionResult> Create([FromBody] SaveGysbjRequest req)
    {
        var result = await _svc.CreateAsync(req);
        return CreatedAtAction(nameof(Get), new { no = result.报价表号 }, result);
    }

    [HttpPut("{no}")]
    public async Task<IActionResult> Update(string no, [FromBody] SaveGysbjRequest req)
    {
        try { return Ok(await _svc.UpdateAsync(no, req)); }
        catch (KeyNotFoundException e) { return NotFound(new { message = e.Message }); }
    }

    [HttpDelete("{no}")]
    public async Task<IActionResult> Delete(string no)
    {
        try { await _svc.DeleteAsync(no); return NoContent(); }
        catch (KeyNotFoundException e) { return NotFound(new { message = e.Message }); }
    }
}
