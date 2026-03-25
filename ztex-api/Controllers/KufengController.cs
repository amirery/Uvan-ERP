using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/kufeng")]
[Authorize]
public class KufengController : ControllerBase
{
    private readonly KufengService _svc;
    public KufengController(KufengService svc) => _svc = svc;

    [HttpGet]
    public async Task<IActionResult> List(
        [FromQuery] int page = 1,
        [FromQuery] int pageSize = 50,
        [FromQuery] string? search = null,
        [FromQuery] string? 仓库 = null)
        => Ok(await _svc.ListAsync(page, pageSize, search, 仓库));

    [HttpGet("warehouses")]
    public async Task<IActionResult> Warehouses()
        => Ok(await _svc.GetWarehouses());
}
