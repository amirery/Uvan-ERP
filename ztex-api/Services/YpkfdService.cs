using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record YpkfdListItem(
    string 开发单号, DateTime? 日期, string? 打样类型, string? 品名简述,
    string? 部门名称, string? 业务员名称, string? 制单员名称,
    bool? 提交, bool? 完成, string? 签审状态);

public record YpkfdLineDto(
    string 序号, string? 业务员, string? 产品编号, string? 产品名称,
    string? 产品规格, string? 材质, string? 门幅, string? 工艺,
    string? 要求完成时间, string? 样品类型, string? 订单号, string? 定单号,
    double? 坯布价格, string? 客户简称, string? 起订量, string? 工厂简称,
    DateTime? 目标开发完成时间, string? 样品需要米数, string? 打样制版费, string? 备注);

public record YpkfdDetailDto(
    string 开发单号, DateTime? 日期, string? 品名简述, string? 打样类型,
    string? 工厂列表, string? 部门名称, string? 业务员名称, string? 制单员名称,
    bool? 完成, bool? 提交, string? 签审状态,
    List<YpkfdLineDto> Lines);

public record SaveYpkfdLineRequest(
    string? 序号, string? 业务员, string? 产品编号, string? 产品名称,
    string? 产品规格, string? 材质, string? 门幅, string? 工艺,
    string? 要求完成时间, string? 样品类型, string? 订单号, string? 定单号,
    double? 坯布价格, string? 客户简称, string? 起订量, string? 工厂简称,
    DateTime? 目标开发完成时间, string? 样品需要米数, string? 打样制版费, string? 备注);

public record SaveYpkfdRequest(
    DateTime? 日期, string? 品名简述, string? 打样类型, string? 工厂列表,
    string? 部门名称, string? 业务员名称, string? 制单员名称,
    List<SaveYpkfdLineRequest> Lines);

public class YpkfdService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;

    public YpkfdService(ZtexScaffoldContext db, SequenceService seq)
    {
        _db = db;
        _seq = seq;
    }

    public async Task<PageResult<YpkfdListItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.样品开发单s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x => x.开发单号.Contains(search)
                || (x.品名简述 != null && x.品名简述.Contains(search))
                || (x.业务员名称 != null && x.业务员名称.Contains(search))
                || (x.打样类型 != null && x.打样类型.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(x => x.日期).ThenByDescending(x => x.开发单号)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new YpkfdListItem(
                x.开发单号, x.日期, x.打样类型, x.品名简述,
                x.部门名称, x.业务员名称, x.制单员名称,
                x.提交, x.完成, x.签审状态))
            .ToListAsync();
        return new PageResult<YpkfdListItem>(items, total);
    }

    public async Task<string> GetNextNoAsync()
        => await _seq.NextAsync(_db.Database, "样品开发单", "开发单号", "YP", 3);

    public async Task<YpkfdDetailDto?> GetAsync(string no)
    {
        var h = await _db.样品开发单s.FirstOrDefaultAsync(x => x.开发单号 == no);
        if (h == null) return null;
        var lines = await _db.样品开发单明细s
            .Where(x => x.开发单号 == no)
            .OrderBy(x => x.序号)
            .Select(x => new YpkfdLineDto(
                x.序号, x.业务员, x.产品编号, x.产品名称,
                x.产品规格, x.材质, x.门幅, x.工艺,
                x.要求完成时间, x.样品类型, x.订单号, x.定单号,
                x.坯布价格, x.客户简称, x.起订量, x.工厂简称,
                x.目标开发完成时间, x.样品需要米数, x.打样制版费, x.备注))
            .ToListAsync();
        return new YpkfdDetailDto(
            h.开发单号, h.日期, h.品名简述, h.打样类型, h.工厂列表,
            h.部门名称, h.业务员名称, h.制单员名称, h.完成, h.提交, h.签审状态, lines);
    }

    public async Task<YpkfdDetailDto> CreateAsync(SaveYpkfdRequest req)
    {
        var no = await GetNextNoAsync();
        var h = new 样品开发单
        {
            开发单号 = no,
            日期 = req.日期,
            品名简述 = req.品名简述,
            打样类型 = req.打样类型,
            工厂列表 = req.工厂列表,
            部门名称 = req.部门名称,
            业务员名称 = req.业务员名称,
            制单员名称 = req.制单员名称,
        };
        _db.样品开发单s.Add(h);
        await SaveLinesAsync(no, req.Lines);
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<YpkfdDetailDto?> UpdateAsync(string no, SaveYpkfdRequest req)
    {
        var h = await _db.样品开发单s.FirstOrDefaultAsync(x => x.开发单号 == no);
        if (h == null) return null;
        h.日期 = req.日期;
        h.品名简述 = req.品名简述;
        h.打样类型 = req.打样类型;
        h.工厂列表 = req.工厂列表;
        h.部门名称 = req.部门名称;
        h.业务员名称 = req.业务员名称;
        h.制单员名称 = req.制单员名称;
        var old = _db.样品开发单明细s.Where(x => x.开发单号 == no);
        _db.样品开发单明细s.RemoveRange(old);
        await SaveLinesAsync(no, req.Lines);
        await _db.SaveChangesAsync();
        return await GetAsync(no);
    }

    public async Task<bool> DeleteAsync(string no)
    {
        var h = await _db.样品开发单s.FirstOrDefaultAsync(x => x.开发单号 == no);
        if (h == null) return false;
        var lines = _db.样品开发单明细s.Where(x => x.开发单号 == no);
        _db.样品开发单明细s.RemoveRange(lines);
        _db.样品开发单s.Remove(h);
        await _db.SaveChangesAsync();
        return true;
    }

    private async Task SaveLinesAsync(string no, List<SaveYpkfdLineRequest> lines)
    {
        for (int i = 0; i < lines.Count; i++)
        {
            var l = lines[i];
            _db.样品开发单明细s.Add(new 样品开发单明细
            {
                开发单号 = no,
                序号 = l.序号 ?? (i + 1).ToString(),
                业务员 = l.业务员,
                产品编号 = l.产品编号,
                产品名称 = l.产品名称,
                产品规格 = l.产品规格,
                材质 = l.材质,
                门幅 = l.门幅,
                工艺 = l.工艺,
                要求完成时间 = l.要求完成时间,
                样品类型 = l.样品类型,
                订单号 = l.订单号,
                定单号 = l.定单号,
                坯布价格 = l.坯布价格,
                客户简称 = l.客户简称,
                起订量 = l.起订量,
                工厂简称 = l.工厂简称,
                目标开发完成时间 = l.目标开发完成时间,
                样品需要米数 = l.样品需要米数,
                打样制版费 = l.打样制版费,
                备注 = l.备注,
            });
        }
        await Task.CompletedTask;
    }
}
