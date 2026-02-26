using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record AmzOrderListItem(int Id, string? 订单号, string? 序号, DateTime? 日期,
    string? 花型中文名称, double? 数量, string? Sku, string? 签审状态, string? 业务员名称);

public record AmzOrderDetailDto(int Id, string? 订单号, string? 序号, DateTime? 日期,
    string? 条形码, string? 花型中文名称, string? 颜色, string? 规格, double? 数量,
    string? 单位, double? 装箱数量, double? 箱数, string? Sku, string? 装箱明细,
    string? 备注, string? 部门名称, string? 业务员名称, string? 签审状态);

public record SaveAmzOrderRequest
{
    public string? 订单号 { get; init; }
    public string? 序号 { get; init; }
    public DateTime? 日期 { get; init; }
    public string? 条形码 { get; init; }
    public string? 花型中文名称 { get; init; }
    public string? 颜色 { get; init; }
    public string? 规格 { get; init; }
    public double? 数量 { get; init; }
    public string? 单位 { get; init; }
    public double? 装箱数量 { get; init; }
    public double? 箱数 { get; init; }
    public string? Sku { get; init; }
    public string? 装箱明细 { get; init; }
    public string? 备注 { get; init; }
    public string? 部门名称 { get; init; }
    public string? 业务员名称 { get; init; }
}

public class AmzOrderService
{
    private readonly ZtexScaffoldContext _db;

    public AmzOrderService(ZtexScaffoldContext db) => _db = db;

    public async Task<PageResult<AmzOrderListItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.Amz订单s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(e => (e.订单号 != null && e.订单号.Contains(search))
                || (e.花型中文名称 != null && e.花型中文名称.Contains(search))
                || (e.Sku != null && e.Sku.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(e => e.Id)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(e => new AmzOrderListItem(e.Id, e.订单号, e.序号, e.日期,
                e.花型中文名称, e.数量, e.Sku, e.签审状态, e.业务员名称))
            .ToListAsync();
        return new PageResult<AmzOrderListItem>(items, total);
    }

    public async Task<AmzOrderDetailDto?> GetAsync(int id)
    {
        var e = await _db.Amz订单s.FindAsync(id);
        if (e == null) return null;
        return new AmzOrderDetailDto(e.Id, e.订单号, e.序号, e.日期,
            e.条形码, e.花型中文名称, e.颜色, e.规格, e.数量,
            e.单位, e.装箱数量, e.箱数, e.Sku, e.装箱明细,
            e.备注, e.部门名称, e.业务员名称, e.签审状态);
    }

    public async Task<int> CreateAsync(SaveAmzOrderRequest req)
    {
        var e = new Amz订单
        {
            订单号 = req.订单号,
            序号 = req.序号,
            日期 = req.日期,
            条形码 = req.条形码,
            花型中文名称 = req.花型中文名称,
            颜色 = req.颜色,
            规格 = req.规格,
            数量 = req.数量,
            单位 = req.单位,
            装箱数量 = req.装箱数量,
            箱数 = req.箱数,
            Sku = req.Sku,
            装箱明细 = req.装箱明细,
            备注 = req.备注,
            部门名称 = req.部门名称,
            业务员名称 = req.业务员名称,
        };
        _db.Amz订单s.Add(e);
        await _db.SaveChangesAsync();
        return e.Id;
    }

    public async Task UpdateAsync(int id, SaveAmzOrderRequest req)
    {
        var e = await _db.Amz订单s.FindAsync(id) ?? throw new KeyNotFoundException();
        e.订单号 = req.订单号;
        e.序号 = req.序号;
        e.日期 = req.日期;
        e.条形码 = req.条形码;
        e.花型中文名称 = req.花型中文名称;
        e.颜色 = req.颜色;
        e.规格 = req.规格;
        e.数量 = req.数量;
        e.单位 = req.单位;
        e.装箱数量 = req.装箱数量;
        e.箱数 = req.箱数;
        e.Sku = req.Sku;
        e.装箱明细 = req.装箱明细;
        e.备注 = req.备注;
        e.部门名称 = req.部门名称;
        e.业务员名称 = req.业务员名称;
        await _db.SaveChangesAsync();
    }

    public async Task DeleteAsync(int id)
    {
        var e = await _db.Amz订单s.FindAsync(id) ?? throw new KeyNotFoundException();
        _db.Amz订单s.Remove(e);
        await _db.SaveChangesAsync();
    }
}
