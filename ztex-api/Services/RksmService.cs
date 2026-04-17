using Microsoft.EntityFrameworkCore;
using ZtexApi.Data;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record RksmItem(
    int Id,
    string? 流转码,
    DateTime? 日期,
    string? 订单号,
    string? 花型中文名称,
    string? 颜色,
    string? 产品规格,
    double? 装箱数量,
    double? 箱数,
    double? 合计数量,
    string? 扫码人,
    string? 码类型,
    string? 批次号,
    string? 成品入库单号,
    string? 产品编号
);

public class RksmService(ZtexScaffoldContext db)
{
    public async Task<(List<RksmItem> Items, int Total)> ListAsync(string? search, string? orderNo, int page, int pageSize)
    {
        var q = db.生产入库扫码s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x => x.流转码!.Contains(search) || x.扫码人!.Contains(search));
        if (!string.IsNullOrWhiteSpace(orderNo))
            q = q.Where(x => x.订单号 == orderNo);

        var total = await q.CountAsync();
        var items = await q.OrderByDescending(x => x.日期)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new RksmItem(x.Id, x.流转码, x.日期, x.订单号, x.花型中文名称,
                x.颜色, x.产品规格, x.装箱数量, x.箱数, x.合计数量,
                x.扫码人, x.码类型, x.批次号, x.成品入库单号, x.产品编号))
            .ToListAsync();
        return (items, total);
    }
}
