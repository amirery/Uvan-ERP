using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/yszk")]
[Authorize]
public class YszkController : ControllerBase
{
    private readonly YszkService _svc;
    public YszkController(YszkService svc) => _svc = svc;

    [HttpGet]
    public async Task<IActionResult> List(
        [FromQuery] int page = 1,
        [FromQuery] int pageSize = 20,
        [FromQuery] string? search = null,
        [FromQuery] bool? hasBalance = null)
        => Ok(await _svc.ListAsync(page, pageSize, search, hasBalance));
}
