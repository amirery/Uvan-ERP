using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/xjd")]
[Authorize]
public class XjdController : ControllerBase
{
    private readonly XjdService _svc;
    public XjdController(XjdService svc) => _svc = svc;

    [HttpGet]
    public async Task<IActionResult> GetList(
        [FromQuery] int page = 1, [FromQuery] int pageSize = 20,
        [FromQuery] string? search = null,
        [FromQuery] bool? completed = null,
        [FromQuery] bool? invalid = null)
        => Ok(await _svc.GetListAsync(page, pageSize, search, completed, invalid));

    [HttpGet("next-no")]
    public async Task<IActionResult> GetNextNo()
        => Ok(new { no = await _svc.GetNextNoAsync() });

    [HttpGet("{no}")]
    public async Task<IActionResult> Get(string no)
    {
        var item = await _svc.GetAsync(no);
        return item == null ? NotFound() : Ok(item);
    }

    [HttpPost]
    public async Task<IActionResult> Create([FromBody] SaveXjdRequest req)
    {
        var result = await _svc.CreateAsync(req);
        return CreatedAtAction(nameof(Get), new { no = result.询价单号 }, result);
    }

    [HttpPut("{no}")]
    public async Task<IActionResult> Update(string no, [FromBody] SaveXjdRequest req)
    {
        try { return Ok(await _svc.UpdateAsync(no, req)); }
        catch (KeyNotFoundException ex) { return NotFound(new { message = ex.Message }); }
    }

    [HttpDelete("{no}")]
    public async Task<IActionResult> Delete(string no)
    {
        try { await _svc.DeleteAsync(no); return NoContent(); }
        catch (KeyNotFoundException ex) { return NotFound(new { message = ex.Message }); }
    }
}
