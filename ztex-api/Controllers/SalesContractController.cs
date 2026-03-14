using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/wxht")]
[Authorize]
public class SalesContractController : ControllerBase
{
    private readonly SalesContractService _svc;

    public SalesContractController(SalesContractService svc) => _svc = svc;

    // GET /api/wxht?page=1&pageSize=20&search=&completed=&approved=
    [HttpGet]
    public async Task<IActionResult> GetList(
        [FromQuery] int page = 1,
        [FromQuery] int pageSize = 20,
        [FromQuery] string? search = null,
        [FromQuery] bool? completed = null,
        [FromQuery] bool? approved = null,
        [FromQuery] string? sortField = null,
        [FromQuery] string? sortOrder = null)
    {
        var result = await _svc.GetListAsync(page, pageSize, search, completed, approved, sortField, sortOrder);
        return Ok(result);
    }

    // GET /api/wxht/next-no
    [HttpGet("next-no")]
    public async Task<IActionResult> GetNextNo()
    {
        var no = await _svc.GetNextNoAsync();
        return Ok(new { no });
    }

    // GET /api/wxht/{no}
    [HttpGet("{no}")]
    public async Task<IActionResult> Get(string no)
    {
        var item = await _svc.GetAsync(no);
        if (item == null) return NotFound();
        return Ok(item);
    }

    // POST /api/wxht
    [HttpPost]
    public async Task<IActionResult> Create([FromBody] SaveContractRequest req)
    {
        var result = await _svc.CreateAsync(req);
        return CreatedAtAction(nameof(Get), new { no = result.合同号 }, result);
    }

    // PUT /api/wxht/{no}
    [HttpPut("{no}")]
    public async Task<IActionResult> Update(string no, [FromBody] SaveContractRequest req)
    {
        try
        {
            var result = await _svc.UpdateAsync(no, req);
            return Ok(result);
        }
        catch (KeyNotFoundException ex)
        {
            return NotFound(new { message = ex.Message });
        }
    }

    // DELETE /api/wxht/{no}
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
