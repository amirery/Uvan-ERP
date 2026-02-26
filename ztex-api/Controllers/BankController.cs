using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/bank")]
[Authorize]
public class BankController : ControllerBase
{
    private readonly BankService _svc;
    public BankController(BankService svc) => _svc = svc;

    [HttpGet]
    public Task<PageResult<BankListItem>> List([FromQuery] int page = 1, [FromQuery] int pageSize = 20,
        [FromQuery] string? search = null) => _svc.ListAsync(page, pageSize, search);

    [HttpGet("{no}")]
    public async Task<IActionResult> Get(string no)
    {
        var d = await _svc.GetAsync(no);
        return d == null ? NotFound() : Ok(d);
    }

    [HttpGet("next-no")]
    public Task<string> NextNo() => _svc.NextNoAsync();

    [HttpPost]
    public async Task<IActionResult> Create([FromBody] SaveBankRequest req)
    {
        var no = await _svc.CreateAsync(req);
        return Ok(new { no });
    }

    [HttpPut("{no}")]
    public async Task<IActionResult> Update(string no, [FromBody] SaveBankRequest req)
    {
        try { await _svc.UpdateAsync(no, req); return Ok(); }
        catch (KeyNotFoundException) { return NotFound(); }
    }

    [HttpDelete("{no}")]
    public async Task<IActionResult> Delete(string no)
    {
        try { await _svc.DeleteAsync(no); return Ok(); }
        catch (KeyNotFoundException) { return NotFound(); }
    }
}
