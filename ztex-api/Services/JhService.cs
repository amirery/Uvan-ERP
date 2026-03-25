using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record JhListItem(
    string 收款编号, DateTime? 日期, string? 外销发票号, string? 外销合同号,
    string? 客户简称, string? 收款类型, decimal? 美金金额, double? 美金汇率,
    DateTime? 结汇日期, decimal? 人民币金额, string? 业务员名称, bool? 提交, string? 签审状态);

public record JhDetailDto(
    string 收款编号, DateTime? 日期, string? 原始单据号, string? 凭证号,
    string? 订单号, string? 外币币别, string? 外销发票号, decimal? 发票金额,
    string? 外销合同号, decimal? 合同金额, string? 客户编号, string? 客户简称,
    string? 客户名称, string? 收款类型, string? 款项项目,
    decimal? 美金金额, decimal? 扣费, double? 美金汇率,
    DateTime? 结汇日期, decimal? 人民币金额,
    string? 备注, string? 业务员编号, string? 业务员名称,
    string? 部门编号, string? 部门名称, string? 录入员,
    string? 收款人, string? 收款银行,
    double? 扣款收入, double? 补贴收入, double? 退税金额, decimal? 收汇差额,
    bool? 锁定, string? 收款特殊说明, bool? 提交, string? 签审状态, bool? 完成,
    double? 客户扣款);

public record SaveJhRequest(
    DateTime? 日期, string? 原始单据号, string? 凭证号,
    string? 订单号, string? 外币币别, string? 外销发票号, decimal? 发票金额,
    string? 外销合同号, decimal? 合同金额, string? 客户编号, string? 客户简称,
    string? 客户名称, string? 收款类型, string? 款项项目,
    decimal? 美金金额, decimal? 扣费, double? 美金汇率,
    DateTime? 结汇日期, decimal? 人民币金额,
    string? 备注, string? 业务员编号, string? 业务员名称,
    string? 部门编号, string? 部门名称, string? 录入员,
    string? 收款人, string? 收款银行,
    double? 扣款收入, double? 补贴收入, double? 退税金额, decimal? 收汇差额,
    string? 收款特殊说明, double? 客户扣款);

public class JhService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;

    public JhService(ZtexScaffoldContext db, SequenceService seq)
    {
        _db = db;
        _seq = seq;
    }

    public async Task<PageResult<JhListItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.结汇记录s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x => x.收款编号.Contains(search)
                || (x.外销发票号 != null && x.外销发票号.Contains(search))
                || (x.外销合同号 != null && x.外销合同号.Contains(search))
                || (x.客户简称 != null && x.客户简称.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(x => x.日期).ThenByDescending(x => x.收款编号)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new JhListItem(
                x.收款编号, x.日期, x.外销发票号, x.外销合同号,
                x.客户简称, x.收款类型, x.美金金额, x.美金汇率,
                x.结汇日期, x.人民币金额, x.业务员名称, x.提交, x.签审状态))
            .ToListAsync();
        return new PageResult<JhListItem>(items, total);
    }

    public async Task<string> GetNextNoAsync()
        => await _seq.NextAsync(_db.Database, "结汇记录", "收款编号", "JH", 4);

    public async Task<JhDetailDto?> GetAsync(string no)
    {
        var h = await _db.结汇记录s.FirstOrDefaultAsync(x => x.收款编号 == no);
        if (h == null) return null;
        return ToDto(h);
    }

    public async Task<JhDetailDto> CreateAsync(SaveJhRequest req)
    {
        var no = await GetNextNoAsync();
        var h = Map(new 结汇记录 { 收款编号 = no }, req);
        _db.结汇记录s.Add(h);
        await _db.SaveChangesAsync();
        return ToDto(h);
    }

    public async Task<JhDetailDto?> UpdateAsync(string no, SaveJhRequest req)
    {
        var h = await _db.结汇记录s.FirstOrDefaultAsync(x => x.收款编号 == no);
        if (h == null) return null;
        Map(h, req);
        await _db.SaveChangesAsync();
        return ToDto(h);
    }

    public async Task<bool> DeleteAsync(string no)
    {
        var h = await _db.结汇记录s.FirstOrDefaultAsync(x => x.收款编号 == no);
        if (h == null) return false;
        _db.结汇记录s.Remove(h);
        await _db.SaveChangesAsync();
        return true;
    }

    private static 结汇记录 Map(结汇记录 h, SaveJhRequest r)
    {
        h.日期 = r.日期;
        h.原始单据号 = r.原始单据号;
        h.凭证号 = r.凭证号;
        h.订单号 = r.订单号;
        h.外币币别 = r.外币币别;
        h.外销发票号 = r.外销发票号;
        h.发票金额 = r.发票金额;
        h.外销合同号 = r.外销合同号;
        h.合同金额 = r.合同金额;
        h.客户编号 = r.客户编号;
        h.客户简称 = r.客户简称;
        h.客户名称 = r.客户名称;
        h.收款类型 = r.收款类型;
        h.款项项目 = r.款项项目;
        h.美金金额 = r.美金金额;
        h.扣费 = r.扣费;
        h.美金汇率 = r.美金汇率;
        h.结汇日期 = r.结汇日期;
        h.人民币金额 = r.人民币金额;
        h.备注 = r.备注;
        h.业务员编号 = r.业务员编号;
        h.业务员名称 = r.业务员名称;
        h.部门编号 = r.部门编号;
        h.部门名称 = r.部门名称;
        h.录入员 = r.录入员;
        h.收款人 = r.收款人;
        h.收款银行 = r.收款银行;
        h.扣款收入 = r.扣款收入;
        h.补贴收入 = r.补贴收入;
        h.退税金额 = r.退税金额;
        h.收汇差额 = r.收汇差额;
        h.收款特殊说明 = r.收款特殊说明;
        h.客户扣款 = r.客户扣款;
        return h;
    }

    private static JhDetailDto ToDto(结汇记录 h) => new(
        h.收款编号, h.日期, h.原始单据号, h.凭证号,
        h.订单号, h.外币币别, h.外销发票号, h.发票金额,
        h.外销合同号, h.合同金额, h.客户编号, h.客户简称,
        h.客户名称, h.收款类型, h.款项项目,
        h.美金金额, h.扣费, h.美金汇率,
        h.结汇日期, h.人民币金额,
        h.备注, h.业务员编号, h.业务员名称,
        h.部门编号, h.部门名称, h.录入员,
        h.收款人, h.收款银行,
        h.扣款收入, h.补贴收入, h.退税金额, h.收汇差额,
        h.锁定, h.收款特殊说明, h.提交, h.签审状态, h.完成,
        h.客户扣款);
}
