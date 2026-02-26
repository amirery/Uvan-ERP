using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

// ─── DTOs ────────────────────────────────────────────────────────────────────

public record GysbjListItem(
    string 报价表号, DateTime? 日期, string? 品名简述,
    string? 业务员名称, string? 签审状态, bool? 完成, bool? 提交);

public record GysbjLineDto(
    int Id, string 序号, DateTime? 询价日期, DateTime? 报价日期,
    string? 工厂简称, string? 工艺, string? 产品编号, string? 产品名称,
    string? 克重, string? 产品规格, string? 材质, string? 门幅,
    double? 价格, string? 业务员, string? 备注);

public record GysbjDetailDto(
    string 报价表号, DateTime? 日期, string? 品名简述, string? 工厂列表,
    string? 部门名称, string? 业务员名称, string? 制单员名称,
    string? 签审状态, bool? 完成, bool? 提交,
    List<GysbjLineDto> Lines);

public record SaveGysbjLineRequest(
    string? 序号, DateTime? 询价日期, DateTime? 报价日期,
    string? 工厂简称, string? 工艺, string? 产品编号, string? 产品名称,
    string? 克重, string? 产品规格, string? 材质, string? 门幅,
    double? 价格, string? 业务员, string? 备注);

public record SaveGysbjRequest(
    DateTime? 日期, string? 品名简述, string? 工厂列表,
    string? 部门名称, string? 业务员名称, string? 制单员名称,
    List<SaveGysbjLineRequest> Lines);

// ─── Service ─────────────────────────────────────────────────────────────────

public class GysbjService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;

    public GysbjService(ZtexScaffoldContext db, SequenceService seq)
    {
        _db = db;
        _seq = seq;
    }

    public async Task<PageResult<GysbjListItem>> GetListAsync(
        int page, int pageSize, string? search, bool? completed)
    {
        var q = _db.供应商报价表s.AsNoTracking().AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(c => c.报价表号.Contains(search) ||
                (c.品名简述 != null && c.品名简述.Contains(search)) ||
                (c.业务员名称 != null && c.业务员名称.Contains(search)));
        if (completed.HasValue)
            q = q.Where(c => c.完成 == completed.Value);

        var total = await q.CountAsync();
        var items = await q
            .OrderByDescending(c => c.报价表号)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(c => new GysbjListItem(
                c.报价表号, c.日期, c.品名简述,
                c.业务员名称, c.签审状态, c.完成, c.提交))
            .ToListAsync();
        return new PageResult<GysbjListItem>(items, total);
    }

    public async Task<GysbjDetailDto?> GetAsync(string no)
    {
        var h = await _db.供应商报价表s.AsNoTracking()
            .FirstOrDefaultAsync(c => c.报价表号 == no);
        if (h == null) return null;

        var lines = await _db.供应商报价表明细s.AsNoTracking()
            .Where(l => l.报价表号 == no).OrderBy(l => l.序号)
            .Select(l => new GysbjLineDto(
                l.Id, l.序号, l.询价日期, l.报价日期,
                l.工厂简称, l.工艺, l.产品编号, l.产品名称,
                l.克重, l.产品规格, l.材质, l.门幅,
                l.价格, l.业务员, l.备注))
            .ToListAsync();

        return new GysbjDetailDto(
            h.报价表号, h.日期, h.品名简述, h.工厂列表,
            h.部门名称, h.业务员名称, h.制单员名称,
            h.签审状态, h.完成, h.提交, lines);
    }

    public async Task<string> GetNextNoAsync()
        => await _seq.GetNextNoAsync("供应商报价表", "报价表号", "GYS");

    public async Task<GysbjDetailDto> CreateAsync(SaveGysbjRequest req)
    {
        var no = await GetNextNoAsync();
        var h = MapHeader(no, req);
        _db.供应商报价表s.Add(h);
        _db.供应商报价表明细s.AddRange(MapLines(no, req.Lines));
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<GysbjDetailDto> UpdateAsync(string no, SaveGysbjRequest req)
    {
        var h = await _db.供应商报价表s.FindAsync(no)
            ?? throw new KeyNotFoundException($"报价表号 {no} 不存在");
        UpdateHeader(h, req);
        _db.供应商报价表明细s.RemoveRange(
            _db.供应商报价表明细s.Where(l => l.报价表号 == no));
        _db.供应商报价表明细s.AddRange(MapLines(no, req.Lines));
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task DeleteAsync(string no)
    {
        var h = await _db.供应商报价表s.FindAsync(no)
            ?? throw new KeyNotFoundException($"报价表号 {no} 不存在");
        _db.供应商报价表明细s.RemoveRange(
            _db.供应商报价表明细s.Where(l => l.报价表号 == no));
        _db.供应商报价表s.Remove(h);
        await _db.SaveChangesAsync();
    }

    // ── helpers ──────────────────────────────────────────────────────────────

    private static 供应商报价表 MapHeader(string no, SaveGysbjRequest req) => new()
    {
        报价表号 = no,
        日期 = req.日期 ?? DateTime.Today,
        品名简述 = req.品名简述, 工厂列表 = req.工厂列表,
        部门名称 = req.部门名称, 业务员名称 = req.业务员名称,
        制单员名称 = req.制单员名称,
    };

    private static void UpdateHeader(供应商报价表 h, SaveGysbjRequest req)
    {
        h.日期 = req.日期 ?? h.日期;
        h.品名简述 = req.品名简述; h.工厂列表 = req.工厂列表;
        h.部门名称 = req.部门名称; h.业务员名称 = req.业务员名称;
        h.制单员名称 = req.制单员名称;
    }

    private static List<供应商报价表明细> MapLines(string no, List<SaveGysbjLineRequest> src)
        => src.Select((l, i) => new 供应商报价表明细
        {
            报价表号 = no,
            序号 = l.序号 ?? (i + 1).ToString(),
            询价日期 = l.询价日期, 报价日期 = l.报价日期,
            工厂简称 = l.工厂简称, 工艺 = l.工艺,
            产品编号 = l.产品编号, 产品名称 = l.产品名称,
            克重 = l.克重, 产品规格 = l.产品规格,
            材质 = l.材质, 门幅 = l.门幅,
            价格 = l.价格, 业务员 = l.业务员, 备注 = l.备注,
        }).ToList();
}
