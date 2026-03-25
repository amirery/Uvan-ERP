using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/fpfy")]
[Authorize]
public class FpfyController : ControllerBase
{
    private readonly FpfyService _svc;
    public FpfyController(FpfyService svc) => _svc = svc;

    [HttpGet]
    public async Task<IActionResult> List([FromQuery] int page = 1, [FromQuery] int pageSize = 20, [FromQuery] string? search = null)
        => Ok(await _svc.ListAsync(page, pageSize, search));

    [HttpGet("{no}")]
    public async Task<IActionResult> Get(string no)
        => Ok(await _svc.GetAsync(no) ?? (object)new { lines = new List<object>(), 发票号 = no });

    [HttpPut("{no}")]
    public async Task<IActionResult> Save(string no, [FromBody] SaveFpfyRequest req)
        => Ok(await _svc.SaveAsync(no, req));

    [HttpDelete("{no}")]
    public async Task<IActionResult> Delete(string no)
    {
        var ok = await _svc.DeleteAsync(no);
        return ok ? NoContent() : NotFound();
    }
}
