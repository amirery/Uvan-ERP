using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using ZtexApi.Services;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/users")]
[Authorize]
public class UserController : ControllerBase
{
    private readonly UserService _svc;

    public UserController(UserService svc) => _svc = svc;

    [HttpGet]
    public async Task<IActionResult> List(
        [FromQuery] int page = 1,
        [FromQuery] int pageSize = 20,
        [FromQuery] string? search = null,
        [FromQuery] string? deptCode = null,
        [FromQuery] string? status = null)
    {
        var result = await _svc.GetListAsync(page, pageSize, search, deptCode, status);
        return Ok(new { items = result.Items, total = result.Total });
    }

    [HttpGet("{id}")]
    public async Task<IActionResult> Get(string id)
    {
        var user = await _svc.GetByIdAsync(id);
        if (user == null) return NotFound(new { message = "用户不存在" });
        return Ok(user);
    }

    [HttpPost]
    public async Task<IActionResult> Create([FromBody] CreateUserRequest req)
    {
        try
        {
            var user = await _svc.CreateAsync(req);
            return Ok(user);
        }
        catch (InvalidOperationException ex)
        {
            return Conflict(new { message = ex.Message });
        }
    }

    [HttpPut("{id}")]
    public async Task<IActionResult> Update(string id, [FromBody] UpdateUserRequest req)
    {
        try
        {
            var user = await _svc.UpdateAsync(id, req);
            return Ok(user);
        }
        catch (KeyNotFoundException ex)
        {
            return NotFound(new { message = ex.Message });
        }
    }

    [HttpDelete("{id}")]
    public async Task<IActionResult> Delete(string id)
    {
        try
        {
            await _svc.DeleteAsync(id);
            return Ok(new { message = "已停用" });
        }
        catch (KeyNotFoundException ex)
        {
            return NotFound(new { message = ex.Message });
        }
    }

    [HttpPost("{id}/reset-password")]
    public async Task<IActionResult> ResetPassword(string id, [FromBody] ResetPasswordRequest req)
    {
        try
        {
            await _svc.ResetPasswordAsync(id, req.NewPassword);
            return Ok(new { message = "密码已重置" });
        }
        catch (KeyNotFoundException ex)
        {
            return NotFound(new { message = ex.Message });
        }
    }
}

public record ResetPasswordRequest(string NewPassword);
