using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/cpckd")]
[Authorize]
public class CpckdController : ControllerBase
{
    private readonly CpckdService _svc;
    public CpckdController(CpckdService svc) => _svc = svc;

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
        var d = await _svc.GetAsync(no);
        return d == null ? NotFound() : Ok(d);
    }

    [HttpPost]
    public async Task<IActionResult> Create([FromBody] SaveCpckdRequest req)
    {
        var detail = await _svc.CreateAsync(req);
        return CreatedAtAction(nameof(Get), new { no = detail.出库单号 }, detail);
    }

    [HttpPut("{no}")]
    public async Task<IActionResult> Update(string no, [FromBody] SaveCpckdRequest req)
    {
        try
        {
            var d = await _svc.UpdateAsync(no, req);
            return Ok(d);
        }
        catch (KeyNotFoundException ex)
        {
            return NotFound(new { message = ex.Message });
        }
    }

    [HttpDelete("{no}")]
    public async Task<IActionResult> Delete(string no)
    {
        try
        {
            await _svc.DeleteAsync(no);
            return NoContent();
        }
        catch (KeyNotFoundException ex)
        {
            return NotFound(new { message = ex.Message });
        }
    }
}
