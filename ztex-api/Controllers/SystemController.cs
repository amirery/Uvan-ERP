using Microsoft.AspNetCore.Mvc;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/system")]
public class SystemController : ControllerBase
{
    private readonly IConfiguration _config;

    private const string AppVersion = "1.0.0";

    public SystemController(IConfiguration config)
    {
        _config = config;
    }

    [HttpGet("info")]
    public IActionResult Info()
    {
        var cs = _config.GetConnectionString("DefaultConnection") ?? "";
        var server = ParseKey(cs, "Server") ?? ParseKey(cs, "Data Source") ?? "-";
        var database = ParseKey(cs, "Database") ?? ParseKey(cs, "Initial Catalog") ?? "-";

        return Ok(new
        {
            server,
            database,
            version = AppVersion,
            copyright = "绍兴绿岸家纺有限公司"
        });
    }

    private static string? ParseKey(string cs, string key)
    {
        foreach (var part in cs.Split(';', StringSplitOptions.RemoveEmptyEntries))
        {
            var idx = part.IndexOf('=');
            if (idx < 0) continue;
            var k = part[..idx].Trim();
            if (string.Equals(k, key, StringComparison.OrdinalIgnoreCase))
                return part[(idx + 1)..].Trim();
        }
        return null;
    }
}
