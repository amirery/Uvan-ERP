using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/bankhzb")]
[Authorize]
public class BankhzbController : ControllerBase
{
    private readonly BankhzbService _svc;
    public BankhzbController(BankhzbService svc) => _svc = svc;

    [HttpGet]
    public Task<PageResult<BankhzbListItem>> GetList(
        [FromQuery] int page = 1,
        [FromQuery] int pageSize = 20,
        [FromQuery] string? search = null)
        => _svc.GetListAsync(page, pageSize, search);

    [HttpGet("{no}")]
    public async Task<IActionResult> Get(string no)
    {
        var d = await _svc.GetAsync(no);
        return d == null ? NotFound() : Ok(d);
    }

    [HttpPost]
    public async Task<IActionResult> Create([FromBody] SaveBankhzbRequest req)
    {
        var detail = await _svc.CreateAsync(req);
        return CreatedAtAction(nameof(Get), new { no = detail.对账单号 }, detail);
    }

    [HttpPut("{no}")]
    public async Task<IActionResult> Update(string no, [FromBody] SaveBankhzbRequest req)
    {
        try
        {
            var detail = await _svc.UpdateAsync(no, req);
            return Ok(detail);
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
