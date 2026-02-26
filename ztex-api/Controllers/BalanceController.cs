using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/balance")]
[Authorize]
public class BalanceController : ControllerBase
{
    private readonly BalanceService _svc;
    public BalanceController(BalanceService svc) => _svc = svc;

    [HttpGet]
    public async Task<IActionResult> List(
        [FromQuery] int page = 1,
        [FromQuery] int pageSize = 20,
        [FromQuery] string? search = null,
        [FromQuery] string? yearMonth = null)
        => Ok(await _svc.ListAsync(page, pageSize, search, yearMonth));
}
