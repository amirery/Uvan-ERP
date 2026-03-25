using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[Authorize]
[ApiController]
[Route("api/rksm")]
public class RksmController(RksmService svc) : ControllerBase
{
    [HttpGet]
    public async Task<IActionResult> List([FromQuery] string? search, [FromQuery] string? orderNo, [FromQuery] int page = 1, [FromQuery] int pageSize = 100)
    {
        var (items, total) = await svc.ListAsync(search, orderNo, page, pageSize);
        return Ok(new { items, total });
    }
}
