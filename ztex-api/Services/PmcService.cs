using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record PmcItem(
    int Id, string? 订单号, DateTime? 生产日期, string? 类型,
    double? 生产数量, string? 填报人, DateTime? 填报时间);

public record SavePmcRequest(
    string? 订单号, DateTime? 生产日期, string? 类型,
    double? 生产数量, string? 填报人);

public class PmcService
{
    private readonly ZtexScaffoldContext _db;
    public PmcService(ZtexScaffoldContext db) => _db = db;

    public async Task<PageResult<PmcItem>> ListAsync(int page, int pageSize, string? search, string? type)
    {
        var q = _db.Pmc生产计划s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x => x.订单号 != null && x.订单号.Contains(search));
        if (!string.IsNullOrWhiteSpace(type))
            q = q.Where(x => x.类型 == type);
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(x => x.Id)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new PmcItem(x.Id, x.订单号, x.生产日期, x.类型, x.生产数量, x.填报人, x.填报时间))
            .ToListAsync();
        return new PageResult<PmcItem>(items, total);
    }

    public async Task<PmcItem?> GetAsync(int id)
    {
        var x = await _db.Pmc生产计划s.FirstOrDefaultAsync(e => e.Id == id);
        return x == null ? null : new PmcItem(x.Id, x.订单号, x.生产日期, x.类型, x.生产数量, x.填报人, x.填报时间);
    }

    public async Task<PmcItem> CreateAsync(SavePmcRequest req)
    {
        var e = new Pmc生产计划
        {
            订单号 = req.订单号,
            生产日期 = req.生产日期,
            类型 = req.类型,
            生产数量 = req.生产数量,
            填报人 = req.填报人,
            填报时间 = DateTime.Now,
        };
        _db.Pmc生产计划s.Add(e);
        await _db.SaveChangesAsync();
        return new PmcItem(e.Id, e.订单号, e.生产日期, e.类型, e.生产数量, e.填报人, e.填报时间);
    }

    public async Task<PmcItem?> UpdateAsync(int id, SavePmcRequest req)
    {
        var e = await _db.Pmc生产计划s.FirstOrDefaultAsync(x => x.Id == id);
        if (e == null) return null;
        e.订单号 = req.订单号;
        e.生产日期 = req.生产日期;
        e.类型 = req.类型;
        e.生产数量 = req.生产数量;
        e.填报人 = req.填报人;
        await _db.SaveChangesAsync();
        return new PmcItem(e.Id, e.订单号, e.生产日期, e.类型, e.生产数量, e.填报人, e.填报时间);
    }

    public async Task<bool> DeleteAsync(int id)
    {
        var e = await _db.Pmc生产计划s.FirstOrDefaultAsync(x => x.Id == id);
        if (e == null) return false;
        _db.Pmc生产计划s.Remove(e);
        await _db.SaveChangesAsync();
        return true;
    }
}
