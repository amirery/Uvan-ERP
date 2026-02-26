using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

// ─── DTOs ────────────────────────────────────────────────────────────────────

public record CgjghtListItem(
    string 合同编号, DateTime? 签订时间, string? 客户简称, string? 外销合同号,
    double? 合计金额, double? 合计数量, string? 币别, bool? 审批ok, string? 业务员名称);

public record CgjghtLineDto(
    int Id, string? 序号, string? 产品编号, string? 产品名称, string? 产品规格,
    double? 数量, string? 数量单位, decimal? 单价, decimal? 金额,
    string? 外销合同号, string? 包装方式, string? 交货时间, string? 备注);

public record CgjghtDetailDto(
    string 合同编号, DateTime? 签订时间, string? 外销合同号, string? 客户编号,
    string? 客户简称, string? 客户名称, string? 签订地点, string? 合同类型,
    string? 币别, double? 汇率, double? 合计金额, double? 合计数量,
    DateTime? 出货日期, string? 付款方式, string? 业务员编号, string? 业务员名称,
    string? 备注, bool? 审批ok,
    List<CgjghtLineDto> Lines);

public record SaveCgjghtLineRequest(
    string? 序号, string? 产品编号, string? 产品名称, string? 产品规格,
    double? 数量, string? 数量单位, decimal? 单价, decimal? 金额,
    string? 外销合同号, string? 包装方式, string? 交货时间, string? 备注);

public record SaveCgjghtRequest(
    DateTime? 签订时间, string? 外销合同号, string? 客户编号, string? 客户简称,
    string? 客户名称, string? 签订地点, string? 合同类型, string? 币别,
    double? 汇率, DateTime? 出货日期, string? 付款方式,
    string? 业务员编号, string? 业务员名称, string? 备注,
    List<SaveCgjghtLineRequest> Lines);

// ─── Service ─────────────────────────────────────────────────────────────────

public class CgjghtService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;

    public CgjghtService(ZtexScaffoldContext db, SequenceService seq)
    {
        _db = db;
        _seq = seq;
    }

    public async Task<PageResult<CgjghtListItem>> GetListAsync(
        int page, int pageSize, string? search, bool? approved)
    {
        var q = _db.购销合同s.AsNoTracking().AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(c => c.合同编号.Contains(search) ||
                (c.客户简称 != null && c.客户简称.Contains(search)) ||
                (c.外销合同号 != null && c.外销合同号.Contains(search)));
        if (approved.HasValue)
            q = q.Where(c => c.审批ok == approved.Value);

        var total = await q.CountAsync();
        var items = await q
            .OrderByDescending(c => c.合同编号)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(c => new CgjghtListItem(
                c.合同编号, c.签订时间, c.客户简称, c.外销合同号,
                c.合计金额, c.合计数量, c.币别, c.审批ok, c.业务员名称))
            .ToListAsync();
        return new PageResult<CgjghtListItem>(items, total);
    }

    public async Task<CgjghtDetailDto?> GetAsync(string no)
    {
        var h = await _db.购销合同s.AsNoTracking().FirstOrDefaultAsync(c => c.合同编号 == no);
        if (h == null) return null;

        var lines = await _db.购销合同明细s.AsNoTracking()
            .Where(l => l.合同编号 == no).OrderBy(l => l.序号)
            .Select(l => new CgjghtLineDto(
                l.Id, l.序号, l.产品编号, l.产品名称, l.产品规格,
                l.数量, l.数量单位, l.单价, l.金额,
                l.外销合同号, l.包装方式, l.交货时间, l.备注))
            .ToListAsync();

        return new CgjghtDetailDto(
            h.合同编号, h.签订时间, h.外销合同号, h.客户编号,
            h.客户简称, h.客户名称, h.签订地点, h.合同类型,
            h.币别, h.汇率, h.合计金额, h.合计数量,
            h.出货日期, h.付款方式, h.业务员编号, h.业务员名称,
            h.备注, h.审批ok, lines);
    }

    public async Task<string> GetNextNoAsync()
        => await _seq.GetNextNoAsync("购销合同", "合同编号", "CGJ");

    public async Task<CgjghtDetailDto> CreateAsync(SaveCgjghtRequest req)
    {
        var no = await GetNextNoAsync();
        var h = MapHeader(no, req);
        _db.购销合同s.Add(h);
        _db.购销合同明细s.AddRange(MapLines(no, req.Lines));
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<CgjghtDetailDto> UpdateAsync(string no, SaveCgjghtRequest req)
    {
        var h = await _db.购销合同s.FindAsync(no)
            ?? throw new KeyNotFoundException($"合同编号 {no} 不存在");
        UpdateHeader(h, req);
        _db.购销合同明细s.RemoveRange(_db.购销合同明细s.Where(l => l.合同编号 == no));
        _db.购销合同明细s.AddRange(MapLines(no, req.Lines));
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task DeleteAsync(string no)
    {
        var h = await _db.购销合同s.FindAsync(no)
            ?? throw new KeyNotFoundException($"合同编号 {no} 不存在");
        _db.购销合同明细s.RemoveRange(_db.购销合同明细s.Where(l => l.合同编号 == no));
        _db.购销合同s.Remove(h);
        await _db.SaveChangesAsync();
    }

    // ── helpers ──────────────────────────────────────────────────────────────

    private static 购销合同 MapHeader(string no, SaveCgjghtRequest req) => new()
    {
        合同编号 = no, 签订时间 = req.签订时间 ?? DateTime.Today,
        外销合同号 = req.外销合同号, 客户编号 = req.客户编号,
        客户简称 = req.客户简称, 客户名称 = req.客户名称,
        签订地点 = req.签订地点, 合同类型 = req.合同类型,
        币别 = req.币别, 汇率 = req.汇率,
        合计金额 = req.Lines.Sum(l => (double?)(l.金额 ?? 0) ?? 0),
        合计数量 = req.Lines.Sum(l => l.数量 ?? 0),
        出货日期 = req.出货日期, 付款方式 = req.付款方式,
        业务员编号 = req.业务员编号, 业务员名称 = req.业务员名称, 备注 = req.备注,
    };

    private static void UpdateHeader(购销合同 h, SaveCgjghtRequest req)
    {
        h.签订时间 = req.签订时间 ?? h.签订时间;
        h.外销合同号 = req.外销合同号; h.客户编号 = req.客户编号;
        h.客户简称 = req.客户简称; h.客户名称 = req.客户名称;
        h.签订地点 = req.签订地点; h.合同类型 = req.合同类型;
        h.币别 = req.币别; h.汇率 = req.汇率;
        h.合计金额 = req.Lines.Sum(l => (double?)(l.金额 ?? 0) ?? 0);
        h.合计数量 = req.Lines.Sum(l => l.数量 ?? 0);
        h.出货日期 = req.出货日期; h.付款方式 = req.付款方式;
        h.业务员编号 = req.业务员编号; h.业务员名称 = req.业务员名称; h.备注 = req.备注;
    }

    private static List<购销合同明细> MapLines(string no, List<SaveCgjghtLineRequest> src)
        => src.Select((l, i) => new 购销合同明细
        {
            合同编号 = no, 序号 = l.序号 ?? (i + 1).ToString(),
            产品编号 = l.产品编号, 产品名称 = l.产品名称, 产品规格 = l.产品规格,
            数量 = l.数量, 数量单位 = l.数量单位, 单价 = l.单价,
            金额 = l.金额 ?? (decimal?)((l.数量 ?? 0) * (double)(l.单价 ?? 0)),
            外销合同号 = l.外销合同号, 包装方式 = l.包装方式,
            交货时间 = l.交货时间, 备注 = l.备注,
        }).ToList();
}
