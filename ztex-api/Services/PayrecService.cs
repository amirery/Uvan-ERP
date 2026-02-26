using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record PayrecListItem(string 付款编号, DateTime? 日期, string 账目类别, string? 结算单位,
    string? 摘要, decimal? 金额, string? 币别, string? 付款方式, string? 签审状态, string? 业务员名称);

public record PayrecDetailDto(string 付款编号, DateTime? 日期, string 账目类别, string? 订单号,
    string? 凭证号, string? 摘要, string? 实际收款人, string? 结算单位, string? 币别,
    decimal? 金额, string? 款项类别, string? 付款银行, string? 付款人, string? 付款方式,
    string? 发票号码, string? 备注, string? 部门名称, string? 业务员名称, string? 签审状态);

public record SavePayrecRequest
{
    public DateTime? 日期 { get; init; }
    public string 账目类别 { get; init; } = "";
    public string? 订单号 { get; init; }
    public string? 凭证号 { get; init; }
    public string? 摘要 { get; init; }
    public string? 实际收款人 { get; init; }
    public string? 结算单位 { get; init; }
    public string? 币别 { get; init; }
    public decimal? 金额 { get; init; }
    public string? 款项类别 { get; init; }
    public string? 付款银行 { get; init; }
    public string? 付款人 { get; init; }
    public string? 付款方式 { get; init; }
    public string? 发票号码 { get; init; }
    public string? 备注 { get; init; }
    public string? 部门名称 { get; init; }
    public string? 业务员名称 { get; init; }
}

public class PayrecService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;

    public PayrecService(ZtexScaffoldContext db, SequenceService seq)
    {
        _db = db;
        _seq = seq;
    }

    public async Task<PageResult<PayrecListItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.付款记录s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(e => e.付款编号.Contains(search)
                || (e.结算单位 != null && e.结算单位.Contains(search))
                || (e.摘要 != null && e.摘要.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(e => e.Id)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(e => new PayrecListItem(e.付款编号, e.日期, e.账目类别, e.结算单位,
                e.摘要, e.金额, e.币别, e.付款方式, e.签审状态, e.业务员名称))
            .ToListAsync();
        return new PageResult<PayrecListItem>(items, total);
    }

    public async Task<PayrecDetailDto?> GetAsync(string no)
    {
        var e = await _db.付款记录s.FindAsync(no);
        if (e == null) return null;
        return new PayrecDetailDto(e.付款编号, e.日期, e.账目类别, e.订单号,
            e.凭证号, e.摘要, e.实际收款人, e.结算单位, e.币别,
            e.金额, e.款项类别, e.付款银行, e.付款人, e.付款方式,
            e.发票号码, e.备注, e.部门名称, e.业务员名称, e.签审状态);
    }

    public Task<string> NextNoAsync() => _seq.GetNextNoAsync("付款记录", "付款编号", "FKJ");

    public async Task<string> CreateAsync(SavePayrecRequest req)
    {
        var no = await NextNoAsync();
        _db.付款记录s.Add(new 付款记录
        {
            付款编号 = no,
            日期 = req.日期,
            账目类别 = req.账目类别,
            订单号 = req.订单号,
            凭证号 = req.凭证号,
            摘要 = req.摘要,
            实际收款人 = req.实际收款人,
            结算单位 = req.结算单位,
            币别 = req.币别,
            金额 = req.金额,
            款项类别 = req.款项类别,
            付款银行 = req.付款银行,
            付款人 = req.付款人,
            付款方式 = req.付款方式,
            发票号码 = req.发票号码,
            备注 = req.备注,
            部门名称 = req.部门名称,
            业务员名称 = req.业务员名称,
        });
        await _db.SaveChangesAsync();
        return no;
    }

    public async Task UpdateAsync(string no, SavePayrecRequest req)
    {
        var e = await _db.付款记录s.FindAsync(no) ?? throw new KeyNotFoundException();
        e.日期 = req.日期;
        e.账目类别 = req.账目类别;
        e.订单号 = req.订单号;
        e.凭证号 = req.凭证号;
        e.摘要 = req.摘要;
        e.实际收款人 = req.实际收款人;
        e.结算单位 = req.结算单位;
        e.币别 = req.币别;
        e.金额 = req.金额;
        e.款项类别 = req.款项类别;
        e.付款银行 = req.付款银行;
        e.付款人 = req.付款人;
        e.付款方式 = req.付款方式;
        e.发票号码 = req.发票号码;
        e.备注 = req.备注;
        e.部门名称 = req.部门名称;
        e.业务员名称 = req.业务员名称;
        await _db.SaveChangesAsync();
    }

    public async Task DeleteAsync(string no)
    {
        var e = await _db.付款记录s.FindAsync(no) ?? throw new KeyNotFoundException();
        _db.付款记录s.Remove(e);
        await _db.SaveChangesAsync();
    }
}
