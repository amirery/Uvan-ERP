using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Controllers;

[ApiController]
[Route("api/[controller]")]
[Authorize]
public class DashboardController : ControllerBase
{
    private readonly ZtexScaffoldContext _db;

    public DashboardController(ZtexScaffoldContext db) => _db = db;

    [HttpGet("stats")]
    public async Task<IActionResult> GetStats()
    {
        var now = DateTime.Now;
        var monthStart = new DateTime(now.Year, now.Month, 1);

        var wxhtCount = await _db.外销合同s.CountAsync(x => x.日期 >= monthStart);
        var fhdCount = await _db.发货单s.CountAsync(x => x.日期 >= monthStart);
        var rkCount = await _db.入库单s.CountAsync(x => x.日期 >= monthStart);
        var ckCount = await _db.出库单s.CountAsync(x => x.日期 >= monthStart);

        return Ok(new
        {
            wxhtCount,
            fhdCount,
            rkCount,
            ckCount,
        });
    }

    [HttpGet("monthly-trend")]
    public async Task<IActionResult> GetMonthlyTrend()
    {
        var now = DateTime.Now;
        var months = Enumerable.Range(0, 6)
            .Select(i => now.AddMonths(-5 + i))
            .ToList();

        var trend = new List<object>();
        foreach (var m in months)
        {
            var start = new DateTime(m.Year, m.Month, 1);
            var end = start.AddMonths(1);
            var wxht = await _db.外销合同s.CountAsync(x => x.日期 >= start && x.日期 < end);
            var fhd = await _db.发货单s.CountAsync(x => x.日期 >= start && x.日期 < end);
            var rk = await _db.入库单s.CountAsync(x => x.日期 >= start && x.日期 < end);
            trend.Add(new { month = m.ToString("yyyy-MM"), wxht, fhd, rk });
        }

        return Ok(trend);
    }
}
