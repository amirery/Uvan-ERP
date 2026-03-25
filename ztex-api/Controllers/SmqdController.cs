using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[Authorize]
[ApiController]
[Route("api/smqd")]
public class SmqdController(SmqdService svc) : ControllerBase
{
    [HttpGet]
    public async Task<IActionResult> List([FromQuery] string? search, [FromQuery] int page = 1, [FromQuery] int pageSize = 100)
    {
        var (items, total) = await svc.ListAsync(search, page, pageSize);
        return Ok(new { items, total });
    }
}
