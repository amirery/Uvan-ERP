using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record YszkItem(
    string 合同号, DateTime? 日期, string? 客户简称, string? 客户名称,
    string? 外币币别, double? 合计金额, double? 定金金额,
    decimal? 收款金额, double? 待收金额,
    DateTime? 收款日期, string? 付款方式, string? 业务员名称, string? 部门名称);

public class YszkService
{
    private readonly ZtexScaffoldContext _db;
    public YszkService(ZtexScaffoldContext db) => _db = db;

    public async Task<PageResult<YszkItem>> ListAsync(int page, int pageSize, string? search, bool? hasBalance)
    {
        var q = _db.外销合同s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x => x.合同号.Contains(search)
                || (x.客户简称 != null && x.客户简称.Contains(search))
                || (x.客户名称 != null && x.客户名称.Contains(search)));
        if (hasBalance == true)
            q = q.Where(x => x.合计金额 != null
                && (x.收款金额 == null || (double?)x.收款金额 < x.合计金额));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(x => x.日期).ThenByDescending(x => x.合同号)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new YszkItem(
                x.合同号, x.日期, x.客户简称, x.客户名称,
                x.外币币别, x.合计金额, x.定金金额,
                x.收款金额,
                x.合计金额 != null
                    ? x.合计金额 - (x.收款金额 != null ? (double)x.收款金额 : 0)
                    : null,
                x.收款日期, x.付款方式, x.业务员名称, x.部门名称))
            .ToListAsync();
        return new PageResult<YszkItem>(items, total);
    }
}
