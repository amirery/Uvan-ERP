using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

public record FcodeSaveRequest(string? Code, string? Name, string? Remark);

[ApiController]
[Route("api/fcode")]
[Authorize]
public class FcodeController : ControllerBase
{
    private readonly FcodeService _svc;
    public FcodeController(FcodeService svc) => _svc = svc;

    [HttpGet("types")]
    public IActionResult Types() => Ok(_svc.GetTableNames());

    [HttpGet("{type}")]
    public async Task<IActionResult> List(string type)
    {
        try { return Ok(await _svc.ListAsync(type)); }
        catch (ArgumentException ex) { return BadRequest(ex.Message); }
    }

    [HttpPost("{type}")]
    public async Task<IActionResult> Create(string type, [FromBody] FcodeSaveRequest req)
    {
        try { return Ok(await _svc.CreateAsync(type, req.Code, req.Name, req.Remark)); }
        catch (ArgumentException ex) { return BadRequest(ex.Message); }
    }

    [HttpPut("{type}/{id:int}")]
    public async Task<IActionResult> Update(string type, int id, [FromBody] FcodeSaveRequest req)
    {
        try
        {
            var ok = await _svc.UpdateAsync(type, id, req.Code, req.Name, req.Remark);
            return ok ? Ok() : NotFound();
        }
        catch (ArgumentException ex) { return BadRequest(ex.Message); }
    }

    [HttpDelete("{type}/{id:int}")]
    public async Task<IActionResult> Delete(string type, int id)
    {
        try
        {
            var ok = await _svc.DeleteAsync(type, id);
            return ok ? NoContent() : NotFound();
        }
        catch (ArgumentException ex) { return BadRequest(ex.Message); }
    }
}
