using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record CbhzItem(
    string? 订单号, double? 订单总成本, double? 面料成本, double? 辅料成本,
    double? 成品加工成本, double? 运费金额, decimal? 费用金额);

public class CbhzService
{
    private readonly ZtexScaffoldContext _db;
    public CbhzService(ZtexScaffoldContext db) => _db = db;

    public async Task<PageResult<CbhzItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.订单总成本汇总views.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x => x.订单号 != null && x.订单号.Contains(search));
        var total = await q.CountAsync();
        var items = await q.OrderBy(x => x.订单号)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new CbhzItem(
                x.订单号, x.订单总成本, x.面料成本, x.辅料成本,
                x.成品加工成本, x.运费金额, x.费用金额))
            .ToListAsync();
        return new PageResult<CbhzItem>(items, total);
    }
}
