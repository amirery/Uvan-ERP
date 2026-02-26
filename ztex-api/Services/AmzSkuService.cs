using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record AmzSkuListItem(string Fnsku, string? Sku, string? 产品中文名称, string? 尺寸,
    int? 装箱数, decimal? 不含税单价, string? Asin);

public record AmzSkuDetailDto(string Fnsku, string? Sku, string? 产品中文名称, string? 尺寸,
    string? 面部颜色, string? 拼接颜色, string? 大扣颜色, int? 装箱数, decimal? 不含税单价,
    int? 扣眼数量, string? Asin, string? Sheet名称, string? 备注);

public record SaveAmzSkuRequest
{
    public string? Sku { get; init; }
    public string? 产品中文名称 { get; init; }
    public string? 尺寸 { get; init; }
    public string? 面部颜色 { get; init; }
    public string? 拼接颜色 { get; init; }
    public string? 大扣颜色 { get; init; }
    public int? 装箱数 { get; init; }
    public decimal? 不含税单价 { get; init; }
    public int? 扣眼数量 { get; init; }
    public string? Asin { get; init; }
    public string? Sheet名称 { get; init; }
    public string? 备注 { get; init; }
}

public class AmzSkuService
{
    private readonly ZtexScaffoldContext _db;

    public AmzSkuService(ZtexScaffoldContext db) => _db = db;

    public async Task<PageResult<AmzSkuListItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.AmzSkus.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(e => e.Fnsku.Contains(search)
                || (e.Sku != null && e.Sku.Contains(search))
                || (e.产品中文名称 != null && e.产品中文名称.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(e => e.Id)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(e => new AmzSkuListItem(e.Fnsku, e.Sku, e.产品中文名称, e.尺寸,
                e.装箱数, e.不含税单价, e.Asin))
            .ToListAsync();
        return new PageResult<AmzSkuListItem>(items, total);
    }

    public async Task<AmzSkuDetailDto?> GetAsync(string fnsku)
    {
        var e = await _db.AmzSkus.FindAsync(fnsku);
        if (e == null) return null;
        return new AmzSkuDetailDto(e.Fnsku, e.Sku, e.产品中文名称, e.尺寸,
            e.面部颜色, e.拼接颜色, e.大扣颜色, e.装箱数, e.不含税单价,
            e.扣眼数量, e.Asin, e.Sheet名称, e.备注);
    }

    public async Task<string> CreateAsync(string fnsku, SaveAmzSkuRequest req)
    {
        _db.AmzSkus.Add(new AmzSku
        {
            Fnsku = fnsku,
            Sku = req.Sku,
            产品中文名称 = req.产品中文名称,
            尺寸 = req.尺寸,
            面部颜色 = req.面部颜色,
            拼接颜色 = req.拼接颜色,
            大扣颜色 = req.大扣颜色,
            装箱数 = req.装箱数,
            不含税单价 = req.不含税单价,
            扣眼数量 = req.扣眼数量,
            Asin = req.Asin,
            Sheet名称 = req.Sheet名称,
            备注 = req.备注,
            新建时间 = DateTime.Now,
        });
        await _db.SaveChangesAsync();
        return fnsku;
    }

    public async Task UpdateAsync(string fnsku, SaveAmzSkuRequest req)
    {
        var e = await _db.AmzSkus.FindAsync(fnsku) ?? throw new KeyNotFoundException();
        e.Sku = req.Sku;
        e.产品中文名称 = req.产品中文名称;
        e.尺寸 = req.尺寸;
        e.面部颜色 = req.面部颜色;
        e.拼接颜色 = req.拼接颜色;
        e.大扣颜色 = req.大扣颜色;
        e.装箱数 = req.装箱数;
        e.不含税单价 = req.不含税单价;
        e.扣眼数量 = req.扣眼数量;
        e.Asin = req.Asin;
        e.Sheet名称 = req.Sheet名称;
        e.备注 = req.备注;
        e.更新时间 = DateTime.Now;
        await _db.SaveChangesAsync();
    }

    public async Task DeleteAsync(string fnsku)
    {
        var e = await _db.AmzSkus.FindAsync(fnsku) ?? throw new KeyNotFoundException();
        _db.AmzSkus.Remove(e);
        await _db.SaveChangesAsync();
    }
}
