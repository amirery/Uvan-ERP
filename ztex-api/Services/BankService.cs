using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record BankListItem(string 对账单号, DateTime? 制单日期, string? 年月, string? 公司,
    double? 收入总金额, double? 支出总金额, bool? 审核ok, string? 部门名称, string? 业务员名称);

public record BankLineDto(string 序号, string? 日期, string? 凭证编号, string? 事项摘要,
    double? 收入, double? 支出, double? 余额);

public record BankDetailDto(string 对账单号, DateTime? 制单日期, string? 年月, string? 公司,
    double? 收入总金额, double? 支出总金额, bool? 审核ok, string? 部门名称, string? 业务员名称,
    List<BankLineDto> lines);

public record SaveBankLineRequest
{
    public string? 序号 { get; init; }
    public string? 日期 { get; init; }
    public string? 凭证编号 { get; init; }
    public string? 事项摘要 { get; init; }
    public double? 收入 { get; init; }
    public double? 支出 { get; init; }
    public double? 余额 { get; init; }
}

public record SaveBankRequest
{
    public DateTime? 制单日期 { get; init; }
    public string? 年月 { get; init; }
    public string? 公司 { get; init; }
    public string? 部门名称 { get; init; }
    public string? 业务员名称 { get; init; }
    public List<SaveBankLineRequest> Lines { get; init; } = new();
}

public class BankService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;

    public BankService(ZtexScaffoldContext db, SequenceService seq)
    {
        _db = db;
        _seq = seq;
    }

    public async Task<PageResult<BankListItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.银行账主表s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(e => e.对账单号.Contains(search)
                || (e.公司 != null && e.公司.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(e => e.Id)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(e => new BankListItem(e.对账单号, e.制单日期, e.年月, e.公司,
                e.收入总金额, e.支出总金额, e.审核ok, e.部门名称, e.业务员名称))
            .ToListAsync();
        return new PageResult<BankListItem>(items, total);
    }

    public async Task<BankDetailDto?> GetAsync(string no)
    {
        var h = await _db.银行账主表s.FindAsync(no);
        if (h == null) return null;
        var lines = await _db.银行账明细s.Where(e => e.对账单号 == no)
            .OrderBy(e => e.序号)
            .Select(e => new BankLineDto(e.序号, e.日期, e.凭证编号, e.事项摘要, e.收入, e.支出, e.余额))
            .ToListAsync();
        return new BankDetailDto(h.对账单号, h.制单日期, h.年月, h.公司,
            h.收入总金额, h.支出总金额, h.审核ok, h.部门名称, h.业务员名称, lines);
    }

    public Task<string> NextNoAsync() => _seq.GetNextNoAsync("银行账主表", "对账单号", "DZD");

    public async Task<string> CreateAsync(SaveBankRequest req)
    {
        var no = await NextNoAsync();
        _db.银行账主表s.Add(new 银行账主表
        {
            对账单号 = no,
            制单日期 = req.制单日期,
            年月 = req.年月,
            公司 = req.公司,
            部门名称 = req.部门名称,
            业务员名称 = req.业务员名称,
        });
        foreach (var l in req.Lines)
            _db.银行账明细s.Add(MapLine(no, l));
        await _db.SaveChangesAsync();
        return no;
    }

    public async Task UpdateAsync(string no, SaveBankRequest req)
    {
        var h = await _db.银行账主表s.FindAsync(no) ?? throw new KeyNotFoundException();
        h.制单日期 = req.制单日期;
        h.年月 = req.年月;
        h.公司 = req.公司;
        h.部门名称 = req.部门名称;
        h.业务员名称 = req.业务员名称;
        _db.银行账明细s.RemoveRange(_db.银行账明细s.Where(e => e.对账单号 == no));
        foreach (var l in req.Lines)
            _db.银行账明细s.Add(MapLine(no, l));
        await _db.SaveChangesAsync();
    }

    public async Task DeleteAsync(string no)
    {
        var h = await _db.银行账主表s.FindAsync(no) ?? throw new KeyNotFoundException();
        _db.银行账明细s.RemoveRange(_db.银行账明细s.Where(e => e.对账单号 == no));
        _db.银行账主表s.Remove(h);
        await _db.SaveChangesAsync();
    }

    private static 银行账明细 MapLine(string no, SaveBankLineRequest l) => new()
    {
        对账单号 = no,
        序号 = l.序号 ?? "",
        日期 = l.日期,
        凭证编号 = l.凭证编号,
        事项摘要 = l.事项摘要,
        收入 = l.收入,
        支出 = l.支出,
        余额 = l.余额,
    };
}
