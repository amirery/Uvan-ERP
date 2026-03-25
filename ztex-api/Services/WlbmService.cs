using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record WlbmListItem(
    string Mtuuid, string? 物料编码, string? 物料名称, string? 物料类别,
    string? 物料单位, string? 面料名称, string? 克重, string? 门幅,
    string? 颜色, string? 材质, string? 供应商, DateTime? 新建日期);

public record WlbmDetailDto(
    string Mtuuid, string? 物料编码, string? 物料名称, string? 物料类别,
    decimal? 单耗, string? 物料单位, string? 面料名称, string? 克重,
    string? 门幅, string? 工序, string? 颜色, string? 花型编号,
    string? 处理, string? 辅料大类, string? 产品规格, string? 外型尺寸,
    string? 材质, string? 备注, string? 签审状态,
    DateTime? 新建日期, string? 新建人, DateTime? 更新日期, string? 更新人,
    string? 供应商, string? Sku, string? 产品款式);

public record SaveWlbmRequest(
    string? 物料编码, string? 物料名称, string? 物料类别,
    decimal? 单耗, string? 物料单位, string? 面料名称, string? 克重,
    string? 门幅, string? 工序, string? 颜色, string? 花型编号,
    string? 处理, string? 辅料大类, string? 产品规格, string? 外型尺寸,
    string? 材质, string? 备注, string? 供应商, string? Sku, string? 产品款式);

public class WlbmService
{
    private readonly ZtexScaffoldContext _db;
    public WlbmService(ZtexScaffoldContext db) => _db = db;

    public async Task<PageResult<WlbmListItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.物料编码库s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x =>
                (x.物料编码 != null && x.物料编码.Contains(search)) ||
                (x.物料名称 != null && x.物料名称.Contains(search)) ||
                (x.物料类别 != null && x.物料类别.Contains(search)) ||
                (x.供应商 != null && x.供应商.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(x => x.新建日期).ThenBy(x => x.物料编码)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new WlbmListItem(
                x.Mtuuid, x.物料编码, x.物料名称, x.物料类别,
                x.物料单位, x.面料名称, x.克重, x.门幅,
                x.颜色, x.材质, x.供应商, x.新建日期))
            .ToListAsync();
        return new PageResult<WlbmListItem>(items, total);
    }

    public async Task<WlbmDetailDto?> GetAsync(string id)
    {
        var x = await _db.物料编码库s.FirstOrDefaultAsync(e => e.Mtuuid == id);
        return x == null ? null : ToDto(x);
    }

    public async Task<WlbmDetailDto> CreateAsync(SaveWlbmRequest req)
    {
        var e = new 物料编码库 { Mtuuid = Guid.NewGuid().ToString(), 新建日期 = DateTime.Now };
        Map(e, req);
        _db.物料编码库s.Add(e);
        await _db.SaveChangesAsync();
        return ToDto(e);
    }

    public async Task<WlbmDetailDto?> UpdateAsync(string id, SaveWlbmRequest req)
    {
        var e = await _db.物料编码库s.FirstOrDefaultAsync(x => x.Mtuuid == id);
        if (e == null) return null;
        Map(e, req);
        e.更新日期 = DateTime.Now;
        await _db.SaveChangesAsync();
        return ToDto(e);
    }

    public async Task<bool> DeleteAsync(string id)
    {
        var e = await _db.物料编码库s.FirstOrDefaultAsync(x => x.Mtuuid == id);
        if (e == null) return false;
        _db.物料编码库s.Remove(e);
        await _db.SaveChangesAsync();
        return true;
    }

    private static void Map(物料编码库 e, SaveWlbmRequest r)
    {
        e.物料编码 = r.物料编码; e.物料名称 = r.物料名称; e.物料类别 = r.物料类别;
        e.单耗 = r.单耗; e.物料单位 = r.物料单位; e.面料名称 = r.面料名称;
        e.克重 = r.克重; e.门幅 = r.门幅; e.工序 = r.工序;
        e.颜色 = r.颜色; e.花型编号 = r.花型编号; e.处理 = r.处理;
        e.辅料大类 = r.辅料大类; e.产品规格 = r.产品规格; e.外型尺寸 = r.外型尺寸;
        e.材质 = r.材质; e.备注 = r.备注; e.供应商 = r.供应商;
        e.Sku = r.Sku; e.产品款式 = r.产品款式;
    }

    private static WlbmDetailDto ToDto(物料编码库 x) => new(
        x.Mtuuid, x.物料编码, x.物料名称, x.物料类别,
        x.单耗, x.物料单位, x.面料名称, x.克重,
        x.门幅, x.工序, x.颜色, x.花型编号,
        x.处理, x.辅料大类, x.产品规格, x.外型尺寸,
        x.材质, x.备注, x.签审状态,
        x.新建日期, x.新建人, x.更新日期, x.更新人,
        x.供应商, x.Sku, x.产品款式);
}
