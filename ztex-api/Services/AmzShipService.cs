using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record AmzShipListItem(string Shipuuid, string? 发货批次, DateTime? 出货日期,
    string? Fnsku, string? Sku, string? 品名, int? 箱数, int? 出货数量, string? 发货人);

public record AmzShipDetailDto(string Shipuuid, string? 发货批次, int? 行号, DateTime? 出货日期,
    string? Fnsku, string? Sku, string? 品名, int? 箱数, int? 单箱数量, int? 出货数量,
    string? 发货人, string? 出货详情, string? 备注);

public record SaveAmzShipRequest
{
    public string? 发货批次 { get; init; }
    public int? 行号 { get; init; }
    public DateTime? 出货日期 { get; init; }
    public string? Fnsku { get; init; }
    public string? Sku { get; init; }
    public string? 品名 { get; init; }
    public int? 箱数 { get; init; }
    public int? 单箱数量 { get; init; }
    public int? 出货数量 { get; init; }
    public string? 发货人 { get; init; }
    public string? 出货详情 { get; init; }
    public string? 备注 { get; init; }
}

public class AmzShipService
{
    private readonly ZtexScaffoldContext _db;

    public AmzShipService(ZtexScaffoldContext db) => _db = db;

    public async Task<PageResult<AmzShipListItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.AmzShips.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(e => (e.发货批次 != null && e.发货批次.Contains(search))
                || (e.Fnsku != null && e.Fnsku.Contains(search))
                || (e.品名 != null && e.品名.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(e => e.Id)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(e => new AmzShipListItem(e.Shipuuid, e.发货批次, e.出货日期,
                e.Fnsku, e.Sku, e.品名, e.箱数, e.出货数量, e.发货人))
            .ToListAsync();
        return new PageResult<AmzShipListItem>(items, total);
    }

    public async Task<AmzShipDetailDto?> GetAsync(string uuid)
    {
        var e = await _db.AmzShips.FindAsync(uuid);
        if (e == null) return null;
        return new AmzShipDetailDto(e.Shipuuid, e.发货批次, e.行号, e.出货日期,
            e.Fnsku, e.Sku, e.品名, e.箱数, e.单箱数量, e.出货数量,
            e.发货人, e.出货详情, e.备注);
    }

    public async Task<string> CreateAsync(SaveAmzShipRequest req)
    {
        var uuid = Guid.NewGuid().ToString();
        _db.AmzShips.Add(new AmzShip
        {
            Shipuuid = uuid,
            发货批次 = req.发货批次,
            行号 = req.行号,
            出货日期 = req.出货日期,
            Fnsku = req.Fnsku,
            Sku = req.Sku,
            品名 = req.品名,
            箱数 = req.箱数,
            单箱数量 = req.单箱数量,
            出货数量 = req.出货数量,
            发货人 = req.发货人,
            出货详情 = req.出货详情,
            备注 = req.备注,
            新建时间 = DateTime.Now,
        });
        await _db.SaveChangesAsync();
        return uuid;
    }

    public async Task UpdateAsync(string uuid, SaveAmzShipRequest req)
    {
        var e = await _db.AmzShips.FindAsync(uuid) ?? throw new KeyNotFoundException();
        e.发货批次 = req.发货批次;
        e.行号 = req.行号;
        e.出货日期 = req.出货日期;
        e.Fnsku = req.Fnsku;
        e.Sku = req.Sku;
        e.品名 = req.品名;
        e.箱数 = req.箱数;
        e.单箱数量 = req.单箱数量;
        e.出货数量 = req.出货数量;
        e.发货人 = req.发货人;
        e.出货详情 = req.出货详情;
        e.备注 = req.备注;
        e.更新时间 = DateTime.Now;
        await _db.SaveChangesAsync();
    }

    public async Task DeleteAsync(string uuid)
    {
        var e = await _db.AmzShips.FindAsync(uuid) ?? throw new KeyNotFoundException();
        _db.AmzShips.Remove(e);
        await _db.SaveChangesAsync();
    }
}
