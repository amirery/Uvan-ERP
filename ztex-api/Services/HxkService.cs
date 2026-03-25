using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record HxkListItem(
    string 花型编号, string? 类型, string? 花型中文名称, string? 花型英文名称,
    string? 客户简称, string? 花型类型, string? 印花方式, string? 印花工厂,
    string? 经纬向, string? 开版尺寸, string? 开版颜色, string? 是否开版, string? 开版时间);

public record SaveHxkRequest(
    string? 类型, string? 花型中文名称, string? 花型英文名称,
    string? 客户简称, string? 花型类型, string? 印花方式, string? 印花工厂,
    string? 经纬向, string? 开版尺寸, string? 开版颜色, string? 是否开版, string? 开版时间);

public class HxkService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;

    public HxkService(ZtexScaffoldContext db, SequenceService seq)
    {
        _db = db;
        _seq = seq;
    }

    public async Task<PageResult<HxkListItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.产品表花型图片库s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x => x.花型编号.Contains(search)
                || (x.花型中文名称 != null && x.花型中文名称.Contains(search))
                || (x.花型英文名称 != null && x.花型英文名称.Contains(search))
                || (x.客户简称 != null && x.客户简称.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderBy(x => x.花型编号)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new HxkListItem(
                x.花型编号, x.类型, x.花型中文名称, x.花型英文名称,
                x.客户简称, x.花型类型, x.印花方式, x.印花工厂,
                x.经纬向, x.开版尺寸, x.开版颜色, x.是否开版, x.开版时间))
            .ToListAsync();
        return new PageResult<HxkListItem>(items, total);
    }

    public async Task<string> GetNextNoAsync()
        => await _seq.NextAsync(_db.Database, "产品表花型图片库", "花型编号", "HX", 4);

    public async Task<HxkListItem?> GetAsync(string no)
    {
        var x = await _db.产品表花型图片库s.FirstOrDefaultAsync(e => e.花型编号 == no);
        return x == null ? null : new HxkListItem(
            x.花型编号, x.类型, x.花型中文名称, x.花型英文名称,
            x.客户简称, x.花型类型, x.印花方式, x.印花工厂,
            x.经纬向, x.开版尺寸, x.开版颜色, x.是否开版, x.开版时间);
    }

    public async Task<HxkListItem> CreateAsync(SaveHxkRequest req)
    {
        var no = await GetNextNoAsync();
        var e = new 产品表花型图片库 { 花型编号 = no };
        Map(e, req);
        _db.产品表花型图片库s.Add(e);
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<HxkListItem?> UpdateAsync(string no, SaveHxkRequest req)
    {
        var e = await _db.产品表花型图片库s.FirstOrDefaultAsync(x => x.花型编号 == no);
        if (e == null) return null;
        Map(e, req);
        await _db.SaveChangesAsync();
        return await GetAsync(no);
    }

    public async Task<bool> DeleteAsync(string no)
    {
        var e = await _db.产品表花型图片库s.FirstOrDefaultAsync(x => x.花型编号 == no);
        if (e == null) return false;
        _db.产品表花型图片库s.Remove(e);
        await _db.SaveChangesAsync();
        return true;
    }

    private static void Map(产品表花型图片库 e, SaveHxkRequest r)
    {
        e.类型 = r.类型; e.花型中文名称 = r.花型中文名称; e.花型英文名称 = r.花型英文名称;
        e.客户简称 = r.客户简称; e.花型类型 = r.花型类型; e.印花方式 = r.印花方式;
        e.印花工厂 = r.印花工厂; e.经纬向 = r.经纬向; e.开版尺寸 = r.开版尺寸;
        e.开版颜色 = r.开版颜色; e.是否开版 = r.是否开版; e.开版时间 = r.开版时间;
    }
}
