using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record KufengItem(
    string? 仓库, string? 工厂简称, string? 工序,
    string? 产品编号, string? 产品名称, string? 产品规格,
    string? 门幅, string? 颜色,
    double? 期初匹数, double? 期初数量, double? 期初金额,
    double? 入库匹数, double? 入库数量, double? 入库金额,
    double? 出库匹数, double? 出库数量, double? 出库金额,
    double? 期末匹数, double? 期末数量, double? 期末金额);

public class KufengService
{
    private readonly ZtexScaffoldContext _db;

    public KufengService(ZtexScaffoldContext db)
    {
        _db = db;
    }

    public async Task<PageResult<KufengItem>> ListAsync(int page, int pageSize, string? search, string? 仓库)
    {
        var q = _db.库存汇总表s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(仓库))
            q = q.Where(x => x.仓库 == 仓库);
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x =>
                (x.产品编号 != null && x.产品编号.Contains(search)) ||
                (x.产品名称 != null && x.产品名称.Contains(search)) ||
                (x.颜色 != null && x.颜色.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderBy(x => x.仓库).ThenBy(x => x.产品编号)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new KufengItem(
                x.仓库, x.工厂简称, x.工序,
                x.产品编号, x.产品名称, x.产品规格,
                x.门幅, x.颜色,
                x.期初匹数, x.期初数量, x.期初金额,
                x.入库匹数, x.入库数量, x.入库金额,
                x.出库匹数, x.出库数量, x.出库金额,
                x.期末匹数, x.期末数量, x.期末金额))
            .ToListAsync();
        return new PageResult<KufengItem>(items, total);
    }

    public async Task<List<string>> GetWarehouses() =>
        await _db.库存汇总表s
            .Where(x => x.仓库 != null)
            .Select(x => x.仓库!)
            .Distinct()
            .OrderBy(x => x)
            .ToListAsync();
}
