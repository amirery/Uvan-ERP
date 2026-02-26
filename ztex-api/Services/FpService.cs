using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record FpListItem(string 流水号, DateTime? 制单日期, string 发票号码, DateTime? 开票日期,
    string? 客户简称, double? 发票金额, int? 税率, string? 开票品名, string? 签审状态, string? 业务员名称);

public record FpDetailDto(string 流水号, DateTime? 制单日期, string 发票号码, DateTime? 开票日期,
    string? 客户简称, string? 客户名称, string? 开票品名, int? 税率, double? 发票金额,
    string? 开票单位, string? 收票人, string? 经办人, string? 订单号, string? 备注,
    string? 部门名称, string? 业务员名称, string? 签审状态);

public record SaveFpRequest
{
    public DateTime? 制单日期 { get; init; }
    public string 发票号码 { get; init; } = "";
    public DateTime? 开票日期 { get; init; }
    public string? 客户简称 { get; init; }
    public string? 客户名称 { get; init; }
    public string? 开票品名 { get; init; }
    public int? 税率 { get; init; }
    public double? 发票金额 { get; init; }
    public string? 开票单位 { get; init; }
    public string? 收票人 { get; init; }
    public string? 经办人 { get; init; }
    public string? 订单号 { get; init; }
    public string? 备注 { get; init; }
    public string? 部门名称 { get; init; }
    public string? 业务员名称 { get; init; }
}

public class FpService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;

    public FpService(ZtexScaffoldContext db, SequenceService seq) { _db = db; _seq = seq; }

    public async Task<PageResult<FpListItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.发票记录s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(e => e.流水号.Contains(search)
                || (e.客户简称 != null && e.客户简称.Contains(search))
                || e.发票号码.Contains(search));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(e => e.Id)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(e => new FpListItem(e.流水号, e.制单日期, e.发票号码, e.开票日期,
                e.客户简称, e.发票金额, e.税率, e.开票品名, e.签审状态, e.业务员名称))
            .ToListAsync();
        return new PageResult<FpListItem>(items, total);
    }

    public async Task<FpDetailDto?> GetAsync(string no)
    {
        var e = await _db.发票记录s.FindAsync(no);
        if (e == null) return null;
        return new FpDetailDto(e.流水号, e.制单日期, e.发票号码, e.开票日期,
            e.客户简称, e.客户名称, e.开票品名, e.税率, e.发票金额,
            e.开票单位, e.收票人, e.经办人, e.订单号, e.备注,
            e.部门名称, e.业务员名称, e.签审状态);
    }

    public Task<string> NextNoAsync() => _seq.GetNextNoAsync("发票记录", "流水号", "FPJ");

    public async Task<string> CreateAsync(SaveFpRequest req)
    {
        var no = await NextNoAsync();
        _db.发票记录s.Add(new 发票记录
        {
            流水号 = no,
            制单日期 = req.制单日期,
            发票号码 = req.发票号码,
            开票日期 = req.开票日期,
            客户简称 = req.客户简称,
            客户名称 = req.客户名称,
            开票品名 = req.开票品名,
            税率 = req.税率,
            发票金额 = req.发票金额,
            开票单位 = req.开票单位,
            收票人 = req.收票人,
            经办人 = req.经办人,
            订单号 = req.订单号,
            备注 = req.备注,
            部门名称 = req.部门名称,
            业务员名称 = req.业务员名称,
        });
        await _db.SaveChangesAsync();
        return no;
    }

    public async Task UpdateAsync(string no, SaveFpRequest req)
    {
        var e = await _db.发票记录s.FindAsync(no) ?? throw new KeyNotFoundException();
        e.制单日期 = req.制单日期;
        e.发票号码 = req.发票号码;
        e.开票日期 = req.开票日期;
        e.客户简称 = req.客户简称;
        e.客户名称 = req.客户名称;
        e.开票品名 = req.开票品名;
        e.税率 = req.税率;
        e.发票金额 = req.发票金额;
        e.开票单位 = req.开票单位;
        e.收票人 = req.收票人;
        e.经办人 = req.经办人;
        e.订单号 = req.订单号;
        e.备注 = req.备注;
        e.部门名称 = req.部门名称;
        e.业务员名称 = req.业务员名称;
        await _db.SaveChangesAsync();
    }

    public async Task DeleteAsync(string no)
    {
        var e = await _db.发票记录s.FindAsync(no) ?? throw new KeyNotFoundException();
        _db.发票记录s.Remove(e);
        await _db.SaveChangesAsync();
    }
}
