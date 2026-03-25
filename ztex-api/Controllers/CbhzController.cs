using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/cbhz")]
[Authorize]
public class CbhzController : ControllerBase
{
    private readonly CbhzService _svc;
    public CbhzController(CbhzService svc) => _svc = svc;

    [HttpGet]
    public async Task<IActionResult> List([FromQuery] int page = 1, [FromQuery] int pageSize = 20, [FromQuery] string? search = null)
        => Ok(await _svc.ListAsync(page, pageSize, search));
}
