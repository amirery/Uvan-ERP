using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/customers")]
[Authorize]
public class CustomerController : ControllerBase
{
    private readonly CustomerService _svc;

    public CustomerController(CustomerService svc) => _svc = svc;

    [HttpGet]
    public async Task<IActionResult> List(
        [FromQuery] int page = 1,
        [FromQuery] int pageSize = 20,
        [FromQuery] string? search = null,
        [FromQuery] string? type = null,
        [FromQuery] bool? disabled = null)
    {
        var result = await _svc.GetListAsync(page, pageSize, search, type, disabled);
        return Ok(new { items = result.Items, total = result.Total });
    }

    /// <summary>快速搜索，用于下拉选择器</summary>
    [HttpGet("search")]
    public async Task<IActionResult> Search([FromQuery] string q = "", [FromQuery] int limit = 30)
    {
        var result = await _svc.SearchAsync(q, limit);
        return Ok(result);
    }

    [HttpGet("{id}")]
    public async Task<IActionResult> Get(string id)
    {
        var item = await _svc.GetByIdAsync(id);
        if (item == null) return NotFound(new { message = "客户不存在" });
        return Ok(item);
    }

    [HttpPost]
    public async Task<IActionResult> Create([FromBody] SaveCustomerRequest req)
    {
        try { return Ok(await _svc.CreateAsync(req)); }
        catch (InvalidOperationException ex) { return Conflict(new { message = ex.Message }); }
    }

    [HttpPut("{id}")]
    public async Task<IActionResult> Update(string id, [FromBody] SaveCustomerRequest req)
    {
        try { return Ok(await _svc.UpdateAsync(id, req)); }
        catch (KeyNotFoundException ex) { return NotFound(new { message = ex.Message }); }
        catch (InvalidOperationException ex) { return Conflict(new { message = ex.Message }); }
    }

    [HttpPost("{id}/toggle-disabled")]
    public async Task<IActionResult> ToggleDisabled(string id, [FromBody] ToggleDisabledRequest req)
    {
        try { await _svc.ToggleDisabledAsync(id, req.Disabled); return Ok(); }
        catch (KeyNotFoundException ex) { return NotFound(new { message = ex.Message }); }
    }
}

public record ToggleDisabledRequest(bool Disabled);
