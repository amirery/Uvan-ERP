using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/yfzk")]
[Authorize]
public class YfzkController : ControllerBase
{
    private readonly YfzkService _svc;
    public YfzkController(YfzkService svc) => _svc = svc;

    [HttpGet]
    public async Task<IActionResult> List(
        [FromQuery] int page = 1,
        [FromQuery] int pageSize = 20,
        [FromQuery] string? search = null,
        [FromQuery] bool? unpaidOnly = null)
        => Ok(await _svc.ListAsync(page, pageSize, search, unpaidOnly));
}
