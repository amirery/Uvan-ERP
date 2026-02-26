using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

// ─── DTOs ────────────────────────────────────────────────────────────────────

public record XjdListItem(
    string 询价单号, DateTime? 询价日期, string? 客户简称, string? 币别,
    double? 合计数量, decimal? 合计金额, bool? 是否完成, bool? 作废, string? 业务员名称);

public record XjdLineDto(
    int Id, string? 序号, string? 产品编号, string? 产品名称, string? 产品规格,
    double? 产品数量, string? 单位, double? 产品单价, decimal? 金额,
    double? 工厂询价, string? 备注, string? 交货时间);

public record XjdDetailDto(
    string 询价单号, DateTime? 询价日期, string? 客户编号, string? 客户简称,
    string? 客户名称, string? 价格条款, string? 币别, string? 备注,
    double? 合计数量, decimal? 合计金额, string? 业务员编号, string? 业务员名称,
    bool? 是否完成, bool? 作废,
    List<XjdLineDto> Lines);

public record SaveXjdLineRequest(
    string? 序号, string? 产品编号, string? 产品名称, string? 产品规格,
    double? 产品数量, string? 单位, double? 产品单价, decimal? 金额,
    double? 工厂询价, string? 备注, string? 交货时间);

public record SaveXjdRequest(
    DateTime? 询价日期, string? 客户编号, string? 客户简称, string? 客户名称,
    string? 价格条款, string? 币别, string? 备注,
    string? 业务员编号, string? 业务员名称,
    List<SaveXjdLineRequest> Lines);

// ─── Service ─────────────────────────────────────────────────────────────────

public class XjdService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;

    public XjdService(ZtexScaffoldContext db, SequenceService seq)
    {
        _db = db;
        _seq = seq;
    }

    public async Task<PageResult<XjdListItem>> GetListAsync(
        int page, int pageSize, string? search, bool? completed, bool? invalid)
    {
        var q = _db.客户询价单s.AsNoTracking().AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(c => c.询价单号.Contains(search) ||
                (c.客户简称 != null && c.客户简称.Contains(search)));
        if (completed.HasValue)
            q = q.Where(c => c.是否完成 == completed.Value);
        if (invalid.HasValue)
            q = q.Where(c => c.作废 == invalid.Value);

        var total = await q.CountAsync();
        var items = await q
            .OrderByDescending(c => c.询价单号)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(c => new XjdListItem(
                c.询价单号, c.询价日期, c.客户简称, c.币别,
                c.合计数量, c.合计金额, c.是否完成, c.作废, c.业务员名称))
            .ToListAsync();
        return new PageResult<XjdListItem>(items, total);
    }

    public async Task<XjdDetailDto?> GetAsync(string no)
    {
        var h = await _db.客户询价单s.AsNoTracking().FirstOrDefaultAsync(c => c.询价单号 == no);
        if (h == null) return null;

        var lines = await _db.客户询价单明细s.AsNoTracking()
            .Where(l => l.询价单号 == no).OrderBy(l => l.序号)
            .Select(l => new XjdLineDto(
                l.Id, l.序号, l.产品编号, l.产品名称, l.产品规格,
                l.产品数量, l.单位, l.产品单价, l.金额,
                l.工厂询价, l.备注, l.交货时间))
            .ToListAsync();

        return new XjdDetailDto(
            h.询价单号, h.询价日期, h.客户编号, h.客户简称,
            h.客户名称, h.价格条款, h.币别, h.备注,
            h.合计数量, h.合计金额, h.业务员编号, h.业务员名称,
            h.是否完成, h.作废, lines);
    }

    public async Task<string> GetNextNoAsync()
        => await _seq.GetNextNoAsync("客户询价单", "询价单号", "XJD");

    public async Task<XjdDetailDto> CreateAsync(SaveXjdRequest req)
    {
        var no = await GetNextNoAsync();
        var h = MapHeader(no, req);
        _db.客户询价单s.Add(h);
        _db.客户询价单明细s.AddRange(MapLines(no, req.Lines));
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<XjdDetailDto> UpdateAsync(string no, SaveXjdRequest req)
    {
        var h = await _db.客户询价单s.FindAsync(no)
            ?? throw new KeyNotFoundException($"询价单号 {no} 不存在");
        UpdateHeader(h, req);
        _db.客户询价单明细s.RemoveRange(_db.客户询价单明细s.Where(l => l.询价单号 == no));
        _db.客户询价单明细s.AddRange(MapLines(no, req.Lines));
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task DeleteAsync(string no)
    {
        var h = await _db.客户询价单s.FindAsync(no)
            ?? throw new KeyNotFoundException($"询价单号 {no} 不存在");
        _db.客户询价单明细s.RemoveRange(_db.客户询价单明细s.Where(l => l.询价单号 == no));
        _db.客户询价单s.Remove(h);
        await _db.SaveChangesAsync();
    }

    private static 客户询价单 MapHeader(string no, SaveXjdRequest req) => new()
    {
        询价单号 = no, 询价日期 = req.询价日期 ?? DateTime.Today,
        客户编号 = req.客户编号, 客户简称 = req.客户简称, 客户名称 = req.客户名称,
        价格条款 = req.价格条款, 币别 = req.币别, 备注 = req.备注,
        合计数量 = req.Lines.Sum(l => l.产品数量 ?? 0),
        合计金额 = req.Lines.Sum(l => l.金额 ?? 0),
        业务员编号 = req.业务员编号, 业务员名称 = req.业务员名称,
    };

    private static void UpdateHeader(客户询价单 h, SaveXjdRequest req)
    {
        h.询价日期 = req.询价日期 ?? h.询价日期;
        h.客户编号 = req.客户编号; h.客户简称 = req.客户简称; h.客户名称 = req.客户名称;
        h.价格条款 = req.价格条款; h.币别 = req.币别; h.备注 = req.备注;
        h.合计数量 = req.Lines.Sum(l => l.产品数量 ?? 0);
        h.合计金额 = req.Lines.Sum(l => l.金额 ?? 0);
        h.业务员编号 = req.业务员编号; h.业务员名称 = req.业务员名称;
    }

    private static List<客户询价单明细> MapLines(string no, List<SaveXjdLineRequest> src)
        => src.Select((l, i) => new 客户询价单明细
        {
            询价单号 = no, 序号 = l.序号 ?? (i + 1).ToString(),
            产品编号 = l.产品编号, 产品名称 = l.产品名称, 产品规格 = l.产品规格,
            产品数量 = l.产品数量, 单位 = l.单位, 产品单价 = l.产品单价,
            金额 = l.金额 ?? (decimal?)((l.产品数量 ?? 0) * (l.产品单价 ?? 0)),
            工厂询价 = l.工厂询价, 备注 = l.备注, 交货时间 = l.交货时间,
        }).ToList();
}
