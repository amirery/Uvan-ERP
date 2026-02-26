using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

// ─── DTOs ────────────────────────────────────────────────────────────────────

public record XshtListItem(
    string 合同号, DateTime? 日期, string? 买方简称, string? 卖方简称,
    double? 合计金额, double? 合计数量, bool? 完成, string? 业务员名称, string? 签审状态);

public record XshtLineDto(
    int Id, string 序号, string? 产品编号, string? 产品名称, string? 产品规格,
    string? 颜色, double? 数量, string? 数量单位, double? 单价, double? 金额,
    double? 箱数, string? 备注);

public record XshtDetailDto(
    string 合同号, DateTime? 日期, string? 合同类型, string? 买方简称, string? 买方名称,
    string? 买方地址, string? 买方电话, string? 买方代表, string? 卖方简称,
    string? 卖方代表, DateTime? 交货日期, string? 签订地址, string? 商品描述,
    double? 合计金额, double? 合计数量, string? 合同条款, string? 备注,
    string? 业务员编号, string? 业务员名称, bool? 完成, string? 签审状态,
    List<XshtLineDto> Lines);

public record SaveXshtLineRequest(
    string? 序号, string? 产品编号, string? 产品名称, string? 产品规格,
    string? 颜色, double? 数量, string? 数量单位, double? 单价, double? 金额,
    double? 箱数, string? 备注);

public record SaveXshtRequest(
    DateTime? 日期, string? 合同类型, string? 买方简称, string? 买方名称,
    string? 买方地址, string? 买方电话, string? 买方代表, string? 卖方简称,
    string? 卖方代表, DateTime? 交货日期, string? 签订地址, string? 商品描述,
    string? 合同条款, string? 备注, string? 业务员编号, string? 业务员名称,
    List<SaveXshtLineRequest> Lines);

// ─── Service ─────────────────────────────────────────────────────────────────

public class XshtService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;

    public XshtService(ZtexScaffoldContext db, SequenceService seq)
    {
        _db = db;
        _seq = seq;
    }

    public async Task<PageResult<XshtListItem>> GetListAsync(
        int page, int pageSize, string? search, bool? completed)
    {
        var q = _db.销售合同s.AsNoTracking().AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(c => c.合同号.Contains(search) ||
                (c.买方简称 != null && c.买方简称.Contains(search)));
        if (completed.HasValue)
            q = q.Where(c => c.完成 == completed.Value);

        var total = await q.CountAsync();
        var items = await q
            .OrderByDescending(c => c.合同号)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(c => new XshtListItem(
                c.合同号, c.日期, c.买方简称, c.卖方简称,
                c.合计金额, c.合计数量, c.完成, c.业务员名称, c.签审状态))
            .ToListAsync();
        return new PageResult<XshtListItem>(items, total);
    }

    public async Task<XshtDetailDto?> GetAsync(string no)
    {
        var h = await _db.销售合同s.AsNoTracking().FirstOrDefaultAsync(c => c.合同号 == no);
        if (h == null) return null;

        var lines = await _db.销售合同明细s.AsNoTracking()
            .Where(l => l.合同号 == no).OrderBy(l => l.序号)
            .Select(l => new XshtLineDto(
                l.Id, l.序号, l.产品编号, l.产品名称, l.产品规格,
                l.颜色, l.数量, l.数量单位, l.单价, l.金额, l.箱数, l.备注))
            .ToListAsync();

        return new XshtDetailDto(
            h.合同号, h.日期, h.合同类型, h.买方简称, h.买方名称,
            h.买方地址, h.买方电话, h.买方代表, h.卖方简称,
            h.卖方代表, h.交货日期, h.签订地址, h.商品描述,
            h.合计金额, h.合计数量, h.合同条款, h.备注,
            h.业务员编号, h.业务员名称, h.完成, h.签审状态, lines);
    }

    public async Task<string> GetNextNoAsync()
        => await _seq.GetNextNoAsync("销售合同", "合同号", "XSH");

    public async Task<XshtDetailDto> CreateAsync(SaveXshtRequest req)
    {
        var no = await GetNextNoAsync();
        var h = MapHeader(no, req);
        _db.销售合同s.Add(h);
        _db.销售合同明细s.AddRange(MapLines(no, req.Lines));
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<XshtDetailDto> UpdateAsync(string no, SaveXshtRequest req)
    {
        var h = await _db.销售合同s.FindAsync(no)
            ?? throw new KeyNotFoundException($"合同号 {no} 不存在");
        UpdateHeader(h, req);
        _db.销售合同明细s.RemoveRange(_db.销售合同明细s.Where(l => l.合同号 == no));
        _db.销售合同明细s.AddRange(MapLines(no, req.Lines));
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task DeleteAsync(string no)
    {
        var h = await _db.销售合同s.FindAsync(no)
            ?? throw new KeyNotFoundException($"合同号 {no} 不存在");
        _db.销售合同明细s.RemoveRange(_db.销售合同明细s.Where(l => l.合同号 == no));
        _db.销售合同s.Remove(h);
        await _db.SaveChangesAsync();
    }

    private static 销售合同 MapHeader(string no, SaveXshtRequest req) => new()
    {
        合同号 = no, 日期 = req.日期 ?? DateTime.Today,
        合同类型 = req.合同类型, 买方简称 = req.买方简称, 买方名称 = req.买方名称,
        买方地址 = req.买方地址, 买方电话 = req.买方电话, 买方代表 = req.买方代表,
        卖方简称 = req.卖方简称, 卖方代表 = req.卖方代表,
        交货日期 = req.交货日期, 签订地址 = req.签订地址, 商品描述 = req.商品描述,
        合计金额 = req.Lines.Sum(l => l.金额 ?? 0),
        合计数量 = req.Lines.Sum(l => l.数量 ?? 0),
        合同条款 = req.合同条款, 备注 = req.备注,
        业务员编号 = req.业务员编号, 业务员名称 = req.业务员名称,
    };

    private static void UpdateHeader(销售合同 h, SaveXshtRequest req)
    {
        h.日期 = req.日期 ?? h.日期; h.合同类型 = req.合同类型;
        h.买方简称 = req.买方简称; h.买方名称 = req.买方名称;
        h.买方地址 = req.买方地址; h.买方电话 = req.买方电话; h.买方代表 = req.买方代表;
        h.卖方简称 = req.卖方简称; h.卖方代表 = req.卖方代表;
        h.交货日期 = req.交货日期; h.签订地址 = req.签订地址; h.商品描述 = req.商品描述;
        h.合计金额 = req.Lines.Sum(l => l.金额 ?? 0);
        h.合计数量 = req.Lines.Sum(l => l.数量 ?? 0);
        h.合同条款 = req.合同条款; h.备注 = req.备注;
        h.业务员编号 = req.业务员编号; h.业务员名称 = req.业务员名称;
    }

    private static List<销售合同明细> MapLines(string no, List<SaveXshtLineRequest> src)
        => src.Select((l, i) => new 销售合同明细
        {
            合同号 = no, 序号 = l.序号 ?? (i + 1).ToString(),
            产品编号 = l.产品编号, 产品名称 = l.产品名称, 产品规格 = l.产品规格,
            颜色 = l.颜色, 数量 = l.数量, 数量单位 = l.数量单位, 单价 = l.单价,
            金额 = l.金额 ?? ((l.数量 ?? 0) * (l.单价 ?? 0)),
            箱数 = l.箱数, 备注 = l.备注,
        }).ToList();
}
