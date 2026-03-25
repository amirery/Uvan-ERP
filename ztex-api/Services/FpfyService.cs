using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record FpfyListItem(
    string 发票号, DateTime? 发票日期, string? 订单号, string? 客户简称,
    string? 货代名称, string? 部门名称, string? 业务员名称,
    double? 费用总金额, string? 输入状态);

public record FpfyLineDto(
    int Id, string 序号, string? 订单号, string? 货代名称, DateTime? 日期,
    string? 费用名称, string? 花型颜色, double? 套色, double? 套色单价,
    double? 金额, string? 备注, double? 无税金额, double? 税率,
    string? 部门名称, string? 业务员名称, bool? 完成);

public record FpfyDetailDto(string 发票号, List<FpfyLineDto> Lines);

public record SaveFpfyLineRequest(
    string? 序号, string? 订单号, string? 货代名称, DateTime? 日期,
    string? 费用名称, string? 花型颜色, double? 套色, double? 套色单价,
    double? 金额, string? 备注, double? 无税金额, double? 税率,
    string? 部门名称, string? 业务员名称);

public record SaveFpfyRequest(List<SaveFpfyLineRequest> Lines);

public class FpfyService
{
    private readonly ZtexScaffoldContext _db;
    public FpfyService(ZtexScaffoldContext db) => _db = db;

    public async Task<PageResult<FpfyListItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.发票费用汇总views.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x => x.发票号.Contains(search)
                || (x.订单号 != null && x.订单号.Contains(search))
                || (x.客户简称 != null && x.客户简称.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(x => x.发票日期).ThenByDescending(x => x.发票号)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new FpfyListItem(
                x.发票号, x.发票日期, x.订单号, x.客户简称,
                x.货代名称, x.部门名称, x.业务员名称,
                x.费用总金额, x.输入状态))
            .ToListAsync();
        return new PageResult<FpfyListItem>(items, total);
    }

    public async Task<FpfyDetailDto?> GetAsync(string 发票号)
    {
        var lines = await _db.发票费用明细s
            .Where(x => x.发票号 == 发票号)
            .OrderBy(x => x.序号)
            .Select(x => new FpfyLineDto(
                x.Id, x.序号, x.订单号, x.货代名称, x.日期,
                x.费用名称, x.花型颜色, x.套色, x.套色单价,
                x.金额, x.备注, x.无税金额, x.税率,
                x.部门名称, x.业务员名称, x.完成))
            .ToListAsync();
        return new FpfyDetailDto(发票号, lines);
    }

    public async Task<FpfyDetailDto> SaveAsync(string no, SaveFpfyRequest req)
    {
        var old = _db.发票费用明细s.Where(x => x.发票号 == no);
        _db.发票费用明细s.RemoveRange(old);
        for (int i = 0; i < req.Lines.Count; i++)
        {
            var l = req.Lines[i];
            _db.发票费用明细s.Add(new 发票费用明细
            {
                发票号 = no,
                序号 = l.序号 ?? (i + 1).ToString(),
                订单号 = l.订单号,
                货代名称 = l.货代名称,
                日期 = l.日期,
                费用名称 = l.费用名称,
                花型颜色 = l.花型颜色,
                套色 = l.套色,
                套色单价 = l.套色单价,
                金额 = l.金额,
                备注 = l.备注,
                无税金额 = l.无税金额,
                税率 = l.税率,
                部门名称 = l.部门名称,
                业务员名称 = l.业务员名称,
            });
        }
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<bool> DeleteAsync(string no)
    {
        var rows = _db.发票费用明细s.Where(x => x.发票号 == no);
        if (!await rows.AnyAsync()) return false;
        _db.发票费用明细s.RemoveRange(rows);
        await _db.SaveChangesAsync();
        return true;
    }
}
