using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record BalanceItem(
    string 年月, string 产品编号,
    double? 期初匹数, double? 期初数量, double? 期初金额,
    double? 本期入库匹数, double? 本期入库数量, double? 本期入库金额,
    double? 本期出库匹数, double? 本期出库数量, double? 本期出库金额,
    double? 期末匹数, double? 期末数量, double? 期末金额,
    bool? 已结账);

public class BalanceService
{
    private readonly ZtexScaffoldContext _db;

    public BalanceService(ZtexScaffoldContext db)
    {
        _db = db;
    }

    public async Task<PageResult<BalanceItem>> ListAsync(int page, int pageSize, string? search, string? yearMonth)
    {
        var q = _db.库存余额表s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(yearMonth))
            q = q.Where(x => x.年月 == yearMonth);
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x => x.产品编号.Contains(search));
        var total = await q.CountAsync();
        var items = await q.OrderBy(x => x.年月).ThenBy(x => x.产品编号)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new BalanceItem(x.年月, x.产品编号, x.期初匹数, x.期初数量, x.期初金额, x.本期入库匹数, x.本期入库数量, x.本期入库金额, x.本期出库匹数, x.本期出库数量, x.本期出库金额, x.期末匹数, x.期末数量, x.期末金额, x.已结账))
            .ToListAsync();
        return new PageResult<BalanceItem>(items, total);
    }
}
