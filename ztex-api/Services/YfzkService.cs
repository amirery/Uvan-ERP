using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record YfzkItem(
    string 申请单号, DateTime? 日期, string? 订单号, string? 收款单位,
    string? 款项内容, string? 币别, double? 金额,
    DateTime? 约定付款期, DateTime? 实际付款时间,
    bool? 是否已付, string? 付款方式, string? 申请人,
    string? 业务员名称, string? 部门名称, string? 签审状态);

public class YfzkService
{
    private readonly ZtexScaffoldContext _db;
    public YfzkService(ZtexScaffoldContext db) => _db = db;

    public async Task<PageResult<YfzkItem>> ListAsync(int page, int pageSize, string? search, bool? unpaidOnly)
    {
        var q = _db.付款申请单s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x => x.申请单号.Contains(search)
                || (x.收款单位 != null && x.收款单位.Contains(search))
                || (x.订单号 != null && x.订单号.Contains(search))
                || (x.款项内容 != null && x.款项内容.Contains(search)));
        if (unpaidOnly == true)
            q = q.Where(x => x.是否已付 != true);
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(x => x.日期).ThenByDescending(x => x.申请单号)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new YfzkItem(
                x.申请单号, x.日期, x.订单号, x.收款单位,
                x.款项内容, x.币别, x.金额,
                x.约定付款期, x.实际付款时间,
                x.是否已付, x.付款方式, x.申请人,
                x.业务员名称, x.部门名称, x.签审状态))
            .ToListAsync();
        return new PageResult<YfzkItem>(items, total);
    }
}
