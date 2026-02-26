using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

// ─── DTOs ────────────────────────────────────────────────────────────────────

public record PayreqListItem(
    string 申请单号, DateTime? 日期, string? 款项内容, string? 收款单位,
    string? 币别, double? 金额, string? 申请人, string? 业务员名称,
    string? 签审状态, bool? 是否已付, bool? 提交);

public record PayreqDetailDto(
    string 申请单号, DateTime? 日期, string? 订单号, string? 款项内容,
    string? 币别, double? 金额, string? 申请事由, string? 付款方式,
    string? 报销凭证, DateTime? 约定付款期, string? 收款单位,
    string? 收款银行, string? 收款账号, string? 申请人, string? 经办人,
    string? 备注, string? 签审状态, bool? 是否已付, bool? 提交,
    string? 部门名称, string? 业务员名称, string? 类型, string? 所属公司,
    DateTime? 实际付款时间);

public record SavePayreqRequest(
    DateTime? 日期, string? 订单号, string? 款项内容,
    string? 币别, double? 金额, string? 申请事由, string? 付款方式,
    string? 报销凭证, DateTime? 约定付款期, string? 收款单位,
    string? 收款银行, string? 收款账号, string? 申请人, string? 经办人,
    string? 备注, string? 部门名称, string? 业务员名称,
    string? 类型, string? 所属公司);

// ─── Service ─────────────────────────────────────────────────────────────────

public class PayreqService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;

    public PayreqService(ZtexScaffoldContext db, SequenceService seq)
    {
        _db = db;
        _seq = seq;
    }

    public async Task<PageResult<PayreqListItem>> GetListAsync(
        int page, int pageSize, string? search, bool? paid)
    {
        var q = _db.付款申请单s.AsNoTracking().AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(c => c.申请单号.Contains(search) ||
                (c.收款单位 != null && c.收款单位.Contains(search)) ||
                (c.款项内容 != null && c.款项内容.Contains(search)) ||
                (c.申请人 != null && c.申请人.Contains(search)));
        if (paid.HasValue)
            q = q.Where(c => c.是否已付 == paid.Value);

        var total = await q.CountAsync();
        var items = await q
            .OrderByDescending(c => c.申请单号)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(c => new PayreqListItem(
                c.申请单号, c.日期, c.款项内容, c.收款单位,
                c.币别, c.金额, c.申请人, c.业务员名称,
                c.签审状态, c.是否已付, c.提交))
            .ToListAsync();
        return new PageResult<PayreqListItem>(items, total);
    }

    public async Task<PayreqDetailDto?> GetAsync(string no)
    {
        var h = await _db.付款申请单s.AsNoTracking()
            .FirstOrDefaultAsync(c => c.申请单号 == no);
        if (h == null) return null;

        return new PayreqDetailDto(
            h.申请单号, h.日期, h.订单号, h.款项内容,
            h.币别, h.金额, h.申请事由, h.付款方式,
            h.报销凭证, h.约定付款期, h.收款单位,
            h.收款银行, h.收款账号, h.申请人, h.经办人,
            h.备注, h.签审状态, h.是否已付, h.提交,
            h.部门名称, h.业务员名称, h.类型, h.所属公司,
            h.实际付款时间);
    }

    public async Task<string> GetNextNoAsync()
        => await _seq.GetNextNoAsync("付款申请单", "申请单号", "FKS");

    public async Task<PayreqDetailDto> CreateAsync(SavePayreqRequest req)
    {
        var no = await GetNextNoAsync();
        var h = new 付款申请单
        {
            申请单号 = no,
            日期 = req.日期 ?? DateTime.Today,
            订单号 = req.订单号, 款项内容 = req.款项内容,
            币别 = req.币别 ?? "RMB", 金额 = req.金额,
            申请事由 = req.申请事由, 付款方式 = req.付款方式,
            报销凭证 = req.报销凭证, 约定付款期 = req.约定付款期,
            收款单位 = req.收款单位, 收款银行 = req.收款银行,
            收款账号 = req.收款账号, 申请人 = req.申请人,
            经办人 = req.经办人, 备注 = req.备注,
            部门名称 = req.部门名称, 业务员名称 = req.业务员名称,
            类型 = req.类型, 所属公司 = req.所属公司,
            更新时间 = DateTime.Now,
        };
        _db.付款申请单s.Add(h);
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<PayreqDetailDto> UpdateAsync(string no, SavePayreqRequest req)
    {
        var h = await _db.付款申请单s.FindAsync(no)
            ?? throw new KeyNotFoundException($"申请单号 {no} 不存在");
        h.日期 = req.日期 ?? h.日期;
        h.订单号 = req.订单号; h.款项内容 = req.款项内容;
        h.币别 = req.币别; h.金额 = req.金额;
        h.申请事由 = req.申请事由; h.付款方式 = req.付款方式;
        h.报销凭证 = req.报销凭证; h.约定付款期 = req.约定付款期;
        h.收款单位 = req.收款单位; h.收款银行 = req.收款银行;
        h.收款账号 = req.收款账号; h.申请人 = req.申请人;
        h.经办人 = req.经办人; h.备注 = req.备注;
        h.部门名称 = req.部门名称; h.业务员名称 = req.业务员名称;
        h.类型 = req.类型; h.所属公司 = req.所属公司;
        h.更新时间 = DateTime.Now;
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task DeleteAsync(string no)
    {
        var h = await _db.付款申请单s.FindAsync(no)
            ?? throw new KeyNotFoundException($"申请单号 {no} 不存在");
        _db.付款申请单s.Remove(h);
        await _db.SaveChangesAsync();
    }
}
