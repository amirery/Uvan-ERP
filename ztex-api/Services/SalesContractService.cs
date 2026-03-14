using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

// ─── DTOs ────────────────────────────────────────────────────────────────────

public record ContractListItem(
    string 合同号, DateTime? 日期, string? 客户简称, string? 客户名称,
    string? 外币币别, double? 合计金额, double? 合计数量, string? 业务员名称,
    bool? 审批ok, bool? 完成, string? 签审状态, string? 客户订单号);

public record ContractLineDto(
    int Id, string? 序号, string? 产品编号, string? 产品名称,
    string? 产品规格, string? 颜色, double? 产品数量, string? 数量单位,
    double? 产品单价, double? 总金额, double? 收购单价, double? 收购金额,
    double? 箱数, string? 包装方式, string? 备注, string? 交货时间);

public record ContractDetailDto(
    string 合同号, DateTime? 日期, string? 客户编号, string? 客户简称,
    string? 客户名称, string? 客户订单号, string? 外币币别, string? 贸易方式,
    string? 价格条款, string? 付款方式, string? 付款说明, DateTime? 装船时间,
    string? 运输方式, string? 起运港口, string? 目的港口, int? 备货天数,
    string? 业务员编号, string? 业务员名称, string? 备注, string? 品名简述,
    double? 合计金额, double? 合计数量, double? 合计件数, double? 总箱数,
    bool? 完成, bool? 审批ok, string? 签审状态, bool? 提交,
    List<ContractLineDto> Lines);

public record SaveContractLineRequest(
    string? 序号, string? 产品编号, string? 产品名称, string? 产品规格,
    string? 颜色, double? 产品数量, string? 数量单位, double? 产品单价,
    double? 总金额, double? 收购单价, double? 收购金额, double? 箱数,
    string? 包装方式, string? 备注, string? 交货时间);

public record SaveContractRequest(
    DateTime? 日期, string? 客户编号, string? 客户简称, string? 客户名称,
    string? 客户订单号, string? 外币币别, string? 贸易方式, string? 价格条款,
    string? 付款方式, string? 付款说明, DateTime? 装船时间, string? 运输方式,
    string? 起运港口, string? 目的港口, int? 备货天数,
    string? 业务员编号, string? 业务员名称, string? 备注, string? 品名简述,
    List<SaveContractLineRequest> Lines);

// ─── Service ─────────────────────────────────────────────────────────────────

public class SalesContractService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;

    public SalesContractService(ZtexScaffoldContext db, SequenceService seq)
    {
        _db = db;
        _seq = seq;
    }

    public async Task<PageResult<ContractListItem>> GetListAsync(
        int page, int pageSize, string? search, bool? completed, bool? approved,
        string? sortField = null, string? sortOrder = null)
    {
        var q = _db.外销合同s.AsNoTracking().AsQueryable();

        if (!string.IsNullOrWhiteSpace(search))
        {
            q = q.Where(c =>
                c.合同号.Contains(search) ||
                (c.客户简称 != null && c.客户简称.Contains(search)) ||
                (c.客户订单号 != null && c.客户订单号.Contains(search)));
        }
        if (completed.HasValue)
            q = q.Where(c => c.完成 == completed.Value);
        if (approved.HasValue)
            q = q.Where(c => c.审批ok == approved.Value);

        var total = await q.CountAsync();
        bool asc = sortOrder == "asc";
        IOrderedQueryable<外销合同> ordered = sortField switch
        {
            "date"          => asc ? q.OrderBy(c => c.日期)           : q.OrderByDescending(c => c.日期),
            "customerShort" => asc ? q.OrderBy(c => c.客户简称)        : q.OrderByDescending(c => c.客户简称),
            "customerOrderNo" => asc ? q.OrderBy(c => c.客户订单号)    : q.OrderByDescending(c => c.客户订单号),
            "currency"      => asc ? q.OrderBy(c => c.外币币别)        : q.OrderByDescending(c => c.外币币别),
            "totalQty"      => asc ? q.OrderBy(c => c.合计数量)        : q.OrderByDescending(c => c.合计数量),
            "totalAmt"      => asc ? q.OrderBy(c => c.合计金额)        : q.OrderByDescending(c => c.合计金额),
            "salesName"     => asc ? q.OrderBy(c => c.业务员名称)      : q.OrderByDescending(c => c.业务员名称),
            _               => q.OrderByDescending(c => c.合同号),
        };
        var items = await ordered
            .Skip((page - 1) * pageSize)
            .Take(pageSize)
            .Select(c => new ContractListItem(
                c.合同号, c.日期, c.客户简称, c.客户名称,
                c.外币币别, c.合计金额, c.合计数量, c.业务员名称,
                c.审批ok, c.完成, c.签审状态, c.客户订单号))
            .ToListAsync();

        return new PageResult<ContractListItem>(items, total);
    }

    public async Task<ContractDetailDto?> GetAsync(string no)
    {
        var h = await _db.外销合同s.AsNoTracking()
            .FirstOrDefaultAsync(c => c.合同号 == no);
        if (h == null) return null;

        var lines = await _db.外销合同明细s.AsNoTracking()
            .Where(l => l.合同号 == no)
            .OrderBy(l => l.序号)
            .Select(l => new ContractLineDto(
                l.Id, l.序号, l.产品编号, l.产品名称,
                l.产品规格, l.颜色, l.产品数量, l.数量单位,
                l.产品单价, l.总金额, l.收购单价, l.收购金额,
                l.箱数, l.包装方式, l.备注, l.交货时间))
            .ToListAsync();

        return new ContractDetailDto(
            h.合同号, h.日期, h.客户编号, h.客户简称,
            h.客户名称, h.客户订单号, h.外币币别, h.贸易方式,
            h.价格条款, h.付款方式, h.付款说明, h.装船时间,
            h.运输方式, h.起运港口, h.目的港口, h.备货天数,
            h.业务员编号, h.业务员名称, h.备注, h.品名简述,
            h.合计金额, h.合计数量, h.合计件数, h.总箱数,
            h.完成, h.审批ok, h.签审状态, h.提交,
            lines);
    }

    public async Task<string> GetNextNoAsync()
        => await _seq.GetNextNoAsync("外销合同", "合同号", "WXH");

    public async Task<ContractDetailDto> CreateAsync(SaveContractRequest req)
    {
        var no = await GetNextNoAsync();

        var header = new 外销合同
        {
            合同号 = no,
            日期 = req.日期 ?? DateTime.Today,
            客户编号 = req.客户编号,
            客户简称 = req.客户简称,
            客户名称 = req.客户名称,
            客户订单号 = req.客户订单号,
            外币币别 = req.外币币别,
            贸易方式 = req.贸易方式,
            价格条款 = req.价格条款,
            付款方式 = req.付款方式,
            付款说明 = req.付款说明,
            装船时间 = req.装船时间,
            运输方式 = req.运输方式,
            起运港口 = req.起运港口,
            目的港口 = req.目的港口,
            备货天数 = req.备货天数,
            业务员编号 = req.业务员编号,
            业务员名称 = req.业务员名称,
            备注 = req.备注,
            品名简述 = req.品名简述,
        };
        RecalcTotals(header, req.Lines);

        _db.外销合同s.Add(header);

        var lines = MapLines(no, req.Lines);
        _db.外销合同明细s.AddRange(lines);

        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<ContractDetailDto> UpdateAsync(string no, SaveContractRequest req)
    {
        var header = await _db.外销合同s.FindAsync(no)
            ?? throw new KeyNotFoundException($"合同号 {no} 不存在");

        header.日期 = req.日期 ?? header.日期;
        header.客户编号 = req.客户编号;
        header.客户简称 = req.客户简称;
        header.客户名称 = req.客户名称;
        header.客户订单号 = req.客户订单号;
        header.外币币别 = req.外币币别;
        header.贸易方式 = req.贸易方式;
        header.价格条款 = req.价格条款;
        header.付款方式 = req.付款方式;
        header.付款说明 = req.付款说明;
        header.装船时间 = req.装船时间;
        header.运输方式 = req.运输方式;
        header.起运港口 = req.起运港口;
        header.目的港口 = req.目的港口;
        header.备货天数 = req.备货天数;
        header.业务员编号 = req.业务员编号;
        header.业务员名称 = req.业务员名称;
        header.备注 = req.备注;
        header.品名简述 = req.品名简述;
        RecalcTotals(header, req.Lines);

        // Replace all lines
        var existing = _db.外销合同明细s.Where(l => l.合同号 == no);
        _db.外销合同明细s.RemoveRange(existing);
        _db.外销合同明细s.AddRange(MapLines(no, req.Lines));

        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task DeleteAsync(string no)
    {
        var header = await _db.外销合同s.FindAsync(no)
            ?? throw new KeyNotFoundException($"合同号 {no} 不存在");

        var lines = _db.外销合同明细s.Where(l => l.合同号 == no);
        _db.外销合同明细s.RemoveRange(lines);
        _db.外销合同s.Remove(header);
        await _db.SaveChangesAsync();
    }

    // ── helpers ──────────────────────────────────────────────────────────────

    private static void RecalcTotals(外销合同 h, List<SaveContractLineRequest> lines)
    {
        h.合计金额 = lines.Sum(l => l.总金额 ?? 0);
        h.合计数量 = lines.Sum(l => l.产品数量 ?? 0);
        h.合计件数 = lines.Sum(l => l.箱数 ?? 0);
        h.收购金额 = lines.Sum(l => l.收购金额 ?? 0);
    }

    private static List<外销合同明细> MapLines(string no, List<SaveContractLineRequest> src)
    {
        return src.Select((l, i) => new 外销合同明细
        {
            合同号 = no,
            序号 = l.序号 ?? (i + 1).ToString(),
            产品编号 = l.产品编号,
            产品名称 = l.产品名称,
            产品规格 = l.产品规格,
            颜色 = l.颜色,
            产品数量 = l.产品数量,
            数量单位 = l.数量单位,
            产品单价 = l.产品单价,
            总金额 = l.总金额 ?? ((l.产品数量 ?? 0) * (l.产品单价 ?? 0)),
            收购单价 = l.收购单价,
            收购金额 = l.收购金额,
            箱数 = l.箱数,
            包装方式 = l.包装方式,
            备注 = l.备注,
            交货时间 = l.交货时间,
        }).ToList();
    }
}
