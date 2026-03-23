using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record ShoukuanListItem(string 收款编号, DateTime? 日期, string? 客户名称, string? 账目类别, decimal? 金额, string? 币别, string? 收款人, string? 业务员名称, string? 签审状态, bool? 完成);

public record ShoukuanDetailDto(
    string 收款编号, DateTime? 日期, string? 账目类别, string? 订单号, string? 凭证号,
    string? 摘要, string? 收款方式, string? 币别, decimal? 金额, string? 付款人,
    string? 结算单位, string? 收款人, string? 收款银行, string? 款项类别,
    string? 备注, bool? 提交, string? 签审状态, string? 部门名称,
    string? 业务员名称, string? 客户名称, bool? 完成);

public record SaveShoukuanRequest(
    DateTime? 日期, string? 账目类别, string? 订单号, string? 凭证号,
    string? 摘要, string? 收款方式, string? 币别, decimal? 金额, string? 付款人,
    string? 结算单位, string? 收款人, string? 收款银行, string? 款项类别,
    string? 备注, string? 部门名称, string? 业务员名称, string? 客户名称);

public class ShoukuanService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;
    public ShoukuanService(ZtexScaffoldContext db, SequenceService seq) { _db = db; _seq = seq; }

    public async Task<PageResult<ShoukuanListItem>> GetListAsync(int page, int pageSize, string? search, bool? completed)
    {
        var q = _db.收款记录s.AsNoTracking().AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(c => c.收款编号.Contains(search) ||
                (c.客户名称 != null && c.客户名称.Contains(search)) ||
                (c.收款人 != null && c.收款人.Contains(search)));
        if (completed.HasValue) q = q.Where(c => c.完成 == completed.Value);
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(c => c.收款编号).Skip((page - 1) * pageSize).Take(pageSize)
            .Select(c => new ShoukuanListItem(c.收款编号, c.日期, c.客户名称, c.账目类别, c.金额, c.币别, c.收款人, c.业务员名称, c.签审状态, c.完成))
            .ToListAsync();
        return new PageResult<ShoukuanListItem>(items, total);
    }

    public async Task<ShoukuanDetailDto?> GetAsync(string no)
    {
        var h = await _db.收款记录s.AsNoTracking().FirstOrDefaultAsync(c => c.收款编号 == no);
        if (h == null) return null;
        return new ShoukuanDetailDto(h.收款编号, h.日期, h.账目类别, h.订单号, h.凭证号, h.摘要, h.收款方式, h.币别, h.金额, h.付款人, h.结算单位, h.收款人, h.收款银行, h.款项类别, h.备注, h.提交, h.签审状态, h.部门名称, h.业务员名称, h.客户名称, h.完成);
    }

    public async Task<string> GetNextNoAsync() => await _seq.GetNextNoAsync("收款记录", "收款编号", "SKR");

    public async Task<ShoukuanDetailDto> CreateAsync(SaveShoukuanRequest req)
    {
        var no = await GetNextNoAsync();
        _db.收款记录s.Add(new 收款记录 {
            收款编号 = no, 日期 = req.日期 ?? DateTime.Today, 账目类别 = req.账目类别 ?? "收款",
            订单号 = req.订单号, 凭证号 = req.凭证号, 摘要 = req.摘要, 收款方式 = req.收款方式,
            币别 = req.币别, 金额 = req.金额, 付款人 = req.付款人, 结算单位 = req.结算单位,
            收款人 = req.收款人, 收款银行 = req.收款银行, 款项类别 = req.款项类别, 备注 = req.备注,
            部门名称 = req.部门名称, 业务员名称 = req.业务员名称, 客户名称 = req.客户名称,
        });
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<ShoukuanDetailDto> UpdateAsync(string no, SaveShoukuanRequest req)
    {
        var h = await _db.收款记录s.FindAsync(no) ?? throw new KeyNotFoundException($"收款编号 {no} 不存在");
        h.日期 = req.日期 ?? h.日期; h.账目类别 = req.账目类别 ?? h.账目类别;
        h.订单号 = req.订单号; h.凭证号 = req.凭证号; h.摘要 = req.摘要; h.收款方式 = req.收款方式;
        h.币别 = req.币别; h.金额 = req.金额; h.付款人 = req.付款人; h.结算单位 = req.结算单位;
        h.收款人 = req.收款人; h.收款银行 = req.收款银行; h.款项类别 = req.款项类别; h.备注 = req.备注;
        h.部门名称 = req.部门名称; h.业务员名称 = req.业务员名称; h.客户名称 = req.客户名称;
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task DeleteAsync(string no)
    {
        var h = await _db.收款记录s.FindAsync(no) ?? throw new KeyNotFoundException($"收款编号 {no} 不存在");
        _db.收款记录s.Remove(h);
        await _db.SaveChangesAsync();
    }
}
