using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record DzListItem(
    string 发票号, string? 合同号, double? 总金额, double? 总数量,
    DateTime? 结汇日期, double? 结汇金额, double? 换汇率,
    bool? 财务审核, string? 审核人);

public record DzDetailDto(
    string 发票号, string? 合同号,
    double? 折扣金额, double? 预付款金额, double? 余额,
    double? 总数量, double? 总件数, double? 总体积, double? 总金额,
    double? 总毛重, double? 总净重,
    double? Fob价, double? 换汇率, double? 当天汇率,
    DateTime? 结汇日期, double? 结汇金额,
    DateTime? 划汇日期, double? 划汇金额,
    DateTime? 预计回款日期, double? 预计收汇金额,
    double? 运费金额, string? 运费条款, double? 人民币运费,
    double? 保险金额, double? 保费, double? 费率,
    double? 佣金百分比, double? 佣金,
    double? 出口退税率, double? 退税金额, double? 银行费用,
    double? 销售成本,
    bool? 提单, bool? 发票, bool? 装箱单, bool? 保险单,
    bool? 质检单, bool? Forma, bool? 一般产地证,
    string? 其他单据, string? 单据特殊要求,
    bool? 财务审核, string? 审核人, string? 录入员,
    string? 备注1, string? 备注2, string? 总备注);

public record SaveDzRequest(
    string? 合同号,
    double? 折扣金额, double? 预付款金额,
    double? 总数量, double? 总件数, double? 总体积, double? 总金额,
    double? 总毛重, double? 总净重,
    double? Fob价, double? 换汇率, double? 当天汇率,
    DateTime? 结汇日期, double? 结汇金额,
    DateTime? 划汇日期, double? 划汇金额,
    DateTime? 预计回款日期, double? 预计收汇金额,
    double? 运费金额, string? 运费条款, double? 人民币运费,
    double? 保险金额, double? 保费, double? 费率,
    double? 佣金百分比, double? 佣金,
    double? 出口退税率, double? 退税金额, double? 银行费用,
    double? 销售成本,
    bool? 提单, bool? 发票, bool? 装箱单, bool? 保险单,
    bool? 质检单, bool? Forma, bool? 一般产地证,
    string? 其他单据, string? 单据特殊要求,
    string? 录入员, string? 备注1, string? 备注2, string? 总备注);

public class DzService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;

    public DzService(ZtexScaffoldContext db, SequenceService seq)
    {
        _db = db;
        _seq = seq;
    }

    public async Task<PageResult<DzListItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.统计资料s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x => x.发票号.Contains(search)
                || (x.合同号 != null && x.合同号.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(x => x.Id)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new DzListItem(x.发票号, x.合同号, x.总金额, x.总数量,
                x.结汇日期, x.结汇金额, x.换汇率, x.财务审核, x.审核人))
            .ToListAsync();
        return new PageResult<DzListItem>(items, total);
    }

    public async Task<DzDetailDto?> GetAsync(string no)
    {
        var h = await _db.统计资料s.FirstOrDefaultAsync(x => x.发票号 == no);
        if (h == null) return null;
        return new DzDetailDto(h.发票号, h.合同号,
            h.折扣金额, h.预付款金额, h.余额,
            h.总数量, h.总件数, h.总体积, h.总金额,
            h.总毛重, h.总净重,
            h.Fob价, h.换汇率, h.当天汇率,
            h.结汇日期, h.结汇金额,
            h.划汇日期, h.划汇金额,
            h.预计回款日期, h.预计收汇金额,
            h.运费金额, h.运费条款, h.人民币运费,
            h.保险金额, h.保费, h.费率,
            h.佣金百分比, h.佣金,
            h.出口退税率, h.退税金额, h.银行费用,
            h.销售成本,
            h.提单, h.发票, h.装箱单, h.保险单,
            h.质检单, h.Forma, h.一般产地证,
            h.其他单据, h.单据特殊要求,
            h.财务审核, h.审核人, h.录入员,
            h.备注1, h.备注2, h.总备注);
    }

    public async Task<string> GetNextNoAsync() =>
        await _seq.GetNextNoAsync("统计资料", "发票号", "INV");

    public async Task<DzDetailDto> CreateAsync(SaveDzRequest req)
    {
        var no = await GetNextNoAsync();
        var h = new 统计资料 { 发票号 = no };
        CopyFields(h, req);
        _db.统计资料s.Add(h);
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<DzDetailDto?> UpdateAsync(string no, SaveDzRequest req)
    {
        var h = await _db.统计资料s.FirstOrDefaultAsync(x => x.发票号 == no);
        if (h == null) return null;
        CopyFields(h, req);
        await _db.SaveChangesAsync();
        return await GetAsync(no);
    }

    public async Task<bool> DeleteAsync(string no)
    {
        var h = await _db.统计资料s.FirstOrDefaultAsync(x => x.发票号 == no);
        if (h == null) return false;
        _db.统计资料s.Remove(h);
        await _db.SaveChangesAsync();
        return true;
    }

    private static void CopyFields(统计资料 h, SaveDzRequest req)
    {
        h.合同号 = req.合同号;
        h.折扣金额 = req.折扣金额;
        h.预付款金额 = req.预付款金额;
        h.总数量 = req.总数量;
        h.总件数 = req.总件数;
        h.总体积 = req.总体积;
        h.总金额 = req.总金额;
        h.总毛重 = req.总毛重;
        h.总净重 = req.总净重;
        h.Fob价 = req.Fob价;
        h.换汇率 = req.换汇率;
        h.当天汇率 = req.当天汇率;
        h.结汇日期 = req.结汇日期;
        h.结汇金额 = req.结汇金额;
        h.划汇日期 = req.划汇日期;
        h.划汇金额 = req.划汇金额;
        h.预计回款日期 = req.预计回款日期;
        h.预计收汇金额 = req.预计收汇金额;
        h.运费金额 = req.运费金额;
        h.运费条款 = req.运费条款;
        h.人民币运费 = req.人民币运费;
        h.保险金额 = req.保险金额;
        h.保费 = req.保费;
        h.费率 = req.费率;
        h.佣金百分比 = req.佣金百分比;
        h.佣金 = req.佣金;
        h.出口退税率 = req.出口退税率;
        h.退税金额 = req.退税金额;
        h.银行费用 = req.银行费用;
        h.销售成本 = req.销售成本;
        h.提单 = req.提单;
        h.发票 = req.发票;
        h.装箱单 = req.装箱单;
        h.保险单 = req.保险单;
        h.质检单 = req.质检单;
        h.Forma = req.Forma;
        h.一般产地证 = req.一般产地证;
        h.其他单据 = req.其他单据;
        h.单据特殊要求 = req.单据特殊要求;
        h.录入员 = req.录入员;
        h.备注1 = req.备注1;
        h.备注2 = req.备注2;
        h.总备注 = req.总备注;
    }
}
