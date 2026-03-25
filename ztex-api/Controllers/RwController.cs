using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[Authorize]
[ApiController]
[Route("api/rw")]
public class RwController(RwService svc) : ControllerBase
{
    [HttpGet]
    public async Task<IActionResult> List([FromQuery] string? search, [FromQuery] int page = 1, [FromQuery] int pageSize = 100)
    {
        var items = await svc.ListAsync(search, page, pageSize);
        var total = await svc.CountAsync(search);
        return Ok(new { items, total });
    }
}
