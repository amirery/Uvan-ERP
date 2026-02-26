using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record KpListItem(string 单据编号, DateTime? 日期, string? 结算单位, string? 开票单位,
    string? 发票号码, double? 开票金额, string? 开票品名, string? 签审状态, string? 业务员名称);

public record KpDetailDto(string 单据编号, DateTime? 日期, string? 结算单位, string? 开票单位,
    string? 发票号码, DateTime? 开票日期, double? 开票金额, string? 开票品名,
    double? 已付款金额, double? 预付款, string? 订单号, string? 备注,
    string? 部门名称, string? 业务员名称, string? 签审状态);

public record SaveKpRequest
{
    public DateTime? 日期 { get; init; }
    public string? 结算单位 { get; init; }
    public string? 开票单位 { get; init; }
    public string? 发票号码 { get; init; }
    public DateTime? 开票日期 { get; init; }
    public double? 开票金额 { get; init; }
    public string? 开票品名 { get; init; }
    public double? 已付款金额 { get; init; }
    public double? 预付款 { get; init; }
    public string? 订单号 { get; init; }
    public string? 备注 { get; init; }
    public string? 部门名称 { get; init; }
    public string? 业务员名称 { get; init; }
}

public class KpService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;

    public KpService(ZtexScaffoldContext db, SequenceService seq) { _db = db; _seq = seq; }

    public async Task<PageResult<KpListItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.开票记录s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(e => e.单据编号.Contains(search)
                || (e.结算单位 != null && e.结算单位.Contains(search))
                || (e.发票号码 != null && e.发票号码.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(e => e.Id)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(e => new KpListItem(e.单据编号, e.日期, e.结算单位, e.开票单位,
                e.发票号码, e.开票金额, e.开票品名, e.签审状态, e.业务员名称))
            .ToListAsync();
        return new PageResult<KpListItem>(items, total);
    }

    public async Task<KpDetailDto?> GetAsync(string no)
    {
        var e = await _db.开票记录s.FindAsync(no);
        if (e == null) return null;
        return new KpDetailDto(e.单据编号, e.日期, e.结算单位, e.开票单位,
            e.发票号码, e.开票日期, e.开票金额, e.开票品名,
            e.已付款金额, e.预付款, e.订单号, e.备注,
            e.部门名称, e.业务员名称, e.签审状态);
    }

    public Task<string> NextNoAsync() => _seq.GetNextNoAsync("开票记录", "单据编号", "KPJ");

    public async Task<string> CreateAsync(SaveKpRequest req)
    {
        var no = await NextNoAsync();
        _db.开票记录s.Add(new 开票记录
        {
            单据编号 = no,
            日期 = req.日期,
            结算单位 = req.结算单位,
            开票单位 = req.开票单位,
            发票号码 = req.发票号码,
            开票日期 = req.开票日期,
            开票金额 = req.开票金额,
            开票品名 = req.开票品名,
            已付款金额 = req.已付款金额,
            预付款 = req.预付款,
            订单号 = req.订单号,
            备注 = req.备注,
            部门名称 = req.部门名称,
            业务员名称 = req.业务员名称,
        });
        await _db.SaveChangesAsync();
        return no;
    }

    public async Task UpdateAsync(string no, SaveKpRequest req)
    {
        var e = await _db.开票记录s.FindAsync(no) ?? throw new KeyNotFoundException();
        e.日期 = req.日期;
        e.结算单位 = req.结算单位;
        e.开票单位 = req.开票单位;
        e.发票号码 = req.发票号码;
        e.开票日期 = req.开票日期;
        e.开票金额 = req.开票金额;
        e.开票品名 = req.开票品名;
        e.已付款金额 = req.已付款金额;
        e.预付款 = req.预付款;
        e.订单号 = req.订单号;
        e.备注 = req.备注;
        e.部门名称 = req.部门名称;
        e.业务员名称 = req.业务员名称;
        await _db.SaveChangesAsync();
    }

    public async Task DeleteAsync(string no)
    {
        var e = await _db.开票记录s.FindAsync(no) ?? throw new KeyNotFoundException();
        _db.开票记录s.Remove(e);
        await _db.SaveChangesAsync();
    }
}
