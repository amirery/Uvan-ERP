using Microsoft.EntityFrameworkCore;
using ZtexApi.Data;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record RwItem(
    int Id,
    string 生产传递单号,
    string? 订单号,
    string? 生产工厂,
    string? 生产工序,
    DateTime? 日期,
    string 产品编号,
    string? 中文名称,
    string? 产品规格,
    string? 产品款式,
    string? 花型中文名称,
    string? 颜色,
    double? 数量,
    double? 生产数量,
    string? 数量单位,
    int? 条码数,
    int? 打印数,
    string? 下单人,
    DateTime? 工厂交货日期,
    string? 已扫码工序
);

public class RwService(ZtexScaffoldContext db)
{
    public async Task<List<RwItem>> ListAsync(string? search, int page, int pageSize)
    {
        var q = db.生产生产任务views.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x => x.订单号!.Contains(search) || x.生产传递单号.Contains(search) || x.中文名称!.Contains(search));

        return await q.OrderByDescending(x => x.日期).ThenBy(x => x.生产传递单号)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new RwItem(
                x.Id, x.生产传递单号, x.订单号, x.生产工厂, x.生产工序,
                x.日期, x.产品编号, x.中文名称, x.产品规格, x.产品款式,
                x.花型中文名称, x.颜色, x.数量, x.生产数量, x.数量单位,
                x.条码数, x.打印数, x.下单人, x.工厂交货日期, x.已扫码工序))
            .ToListAsync();
    }

    public async Task<int> CountAsync(string? search)
    {
        var q = db.生产生产任务views.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x => x.订单号!.Contains(search) || x.生产传递单号.Contains(search) || x.中文名称!.Contains(search));
        return await q.CountAsync();
    }
}
