using Microsoft.EntityFrameworkCore;
using ZtexApi.Data;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record DdhListItem(
    int Id,
    string 订单号,
    DateTime? 日期,
    string? 订单来源,
    string? 客户订单号,
    string? 客户简称,
    string? 产品名称,
    string? 数量,
    string? 订单状态,
    DateTime? 工厂交期,
    string? 船期,
    string? 操作人,
    string? 理单人员,
    bool? 工厂已完成,
    string? 面料情况,
    string? 辅料情况,
    string? 产品类别,
    double? 已完成数量,
    string? 订单备注
);

public record DdhDetailDto(
    int Id,
    string 订单号,
    string? 号码类型,
    DateTime? 日期,
    string? 订单来源,
    string? 客户订单号,
    string? 客户编号,
    string? 客户简称,
    string? 客户名称,
    string? 产品编号,
    string? 产品名称,
    string? 数量,
    string? 目的港,
    DateTime? 下单日期,
    DateTime? 工厂交期,
    string? 船期,
    string? 加工单位,
    string? 操作人,
    string? 部门编号,
    string? 部门名称,
    string? 业务员编号,
    string? 业务员名称,
    string? 理单人员,
    string? 工厂,
    string? 订单状态,
    string? 签审状态,
    bool? 完成,
    bool? 工厂已完成,
    string? 面料情况,
    string? 辅料情况,
    string? 订单备注,
    string? 备注,
    string? 产品类别,
    string? 产品款式,
    string? 所属公司,
    decimal? 销售金额
);

public record SaveDdhRequest(
    string? 号码类型,
    DateTime? 日期,
    string? 订单来源,
    string? 客户订单号,
    string? 客户编号,
    string? 客户简称,
    string? 客户名称,
    string? 产品编号,
    string? 产品名称,
    string? 数量,
    string? 目的港,
    DateTime? 下单日期,
    DateTime? 工厂交期,
    string? 船期,
    string? 加工单位,
    string? 操作人,
    string? 部门编号,
    string? 部门名称,
    string? 业务员编号,
    string? 业务员名称,
    string? 理单人员,
    string? 工厂,
    string? 订单状态,
    string? 签审状态,
    bool? 完成,
    bool? 工厂已完成,
    string? 面料情况,
    string? 辅料情况,
    string? 订单备注,
    string? 备注,
    string? 产品类别,
    string? 产品款式,
    string? 所属公司,
    decimal? 销售金额
);

public class DdhService(ZtexScaffoldContext db, SequenceService seq)
{
    public async Task<(List<DdhListItem> Items, int Total)> ListAsync(
        string? search, DateTime? dateFrom, DateTime? dateTo,
        int page, int pageSize)
    {
        var q = db.订单号表s.AsQueryable();

        if (!string.IsNullOrWhiteSpace(search))
        {
            var s = search.Trim();
            q = q.Where(x =>
                x.订单号.Contains(s) ||
                (x.客户订单号 != null && x.客户订单号.Contains(s)) ||
                (x.客户简称 != null && x.客户简称.Contains(s)) ||
                (x.客户名称 != null && x.客户名称.Contains(s)) ||
                (x.产品名称 != null && x.产品名称.Contains(s)) ||
                (x.订单来源 != null && x.订单来源.Contains(s)) ||
                (x.订单状态 != null && x.订单状态.Contains(s)) ||
                (x.操作人 != null && x.操作人.Contains(s)) ||
                (x.理单人员 != null && x.理单人员.Contains(s)) ||
                (x.面料情况 != null && x.面料情况.Contains(s)) ||
                (x.辅料情况 != null && x.辅料情况.Contains(s)) ||
                (x.产品类别 != null && x.产品类别.Contains(s)) ||
                (x.订单备注 != null && x.订单备注.Contains(s)) ||
                (x.数量 != null && x.数量.Contains(s)) ||
                (x.船期 != null && x.船期.Contains(s))
            );
        }
        if (dateFrom.HasValue)
            q = q.Where(x => x.日期 >= dateFrom.Value);
        if (dateTo.HasValue)
            q = q.Where(x => x.日期 < dateTo.Value.AddDays(1));

        var total = await q.CountAsync();

        // SQL Server 2008 不支持 OFFSET...FETCH，使用 raw SQL 分页
        var ordered = q
            .OrderByDescending(x => x.更新日期)
            .ThenByDescending(x => x.订单号);

        // 用 AsEnumerable 在内存中分页（数据量可控时安全）
        // 先只取前 page*pageSize 条记录到内存
        var topN = page * pageSize;
        var allItems = await ordered
            .Take(topN)
            .Select(x => new DdhListItem(
                x.Id, x.订单号, x.日期, x.订单来源, x.客户订单号, x.客户简称,
                x.产品名称, x.数量, x.订单状态, x.工厂交期, x.船期,
                x.操作人, x.理单人员, x.工厂已完成, x.面料情况, x.辅料情况,
                x.产品类别, x.已完成数量, x.订单备注))
            .ToListAsync();
        var items = allItems.Skip((page - 1) * pageSize).ToList();
        return (items, total);
    }

    public async Task<DdhDetailDto?> GetAsync(int id)
    {
        var x = await db.订单号表s.FirstOrDefaultAsync(e => e.Id == id);
        if (x == null) return null;
        return ToDto(x);
    }

    public async Task<DdhDetailDto> CreateAsync(SaveDdhRequest req)
    {
        var orderNo = await seq.NextAsync("ZX");
        var entity = Apply(new 订单号表 { 订单号 = orderNo }, req);
        db.订单号表s.Add(entity);
        await db.SaveChangesAsync();
        return ToDto(entity);
    }

    public async Task<DdhDetailDto?> UpdateAsync(int id, SaveDdhRequest req)
    {
        var entity = await db.订单号表s.FirstOrDefaultAsync(e => e.Id == id);
        if (entity == null) return null;
        Apply(entity, req);
        await db.SaveChangesAsync();
        return ToDto(entity);
    }

    public async Task DeleteAsync(int id)
    {
        var entity = await db.订单号表s.FirstOrDefaultAsync(e => e.Id == id);
        if (entity != null) { db.订单号表s.Remove(entity); await db.SaveChangesAsync(); }
    }

    private static 订单号表 Apply(订单号表 e, SaveDdhRequest r)
    {
        e.号码类型 = r.号码类型;
        e.日期 = r.日期;
        e.订单来源 = r.订单来源;
        e.客户订单号 = r.客户订单号;
        e.客户编号 = r.客户编号;
        e.客户简称 = r.客户简称;
        e.客户名称 = r.客户名称;
        e.产品编号 = r.产品编号;
        e.产品名称 = r.产品名称;
        e.数量 = r.数量;
        e.目的港 = r.目的港;
        e.下单日期 = r.下单日期;
        e.工厂交期 = r.工厂交期;
        e.船期 = r.船期;
        e.加工单位 = r.加工单位;
        e.操作人 = r.操作人;
        e.部门编号 = r.部门编号;
        e.部门名称 = r.部门名称;
        e.业务员编号 = r.业务员编号;
        e.业务员名称 = r.业务员名称;
        e.理单人员 = r.理单人员;
        e.工厂 = r.工厂;
        e.订单状态 = r.订单状态;
        e.签审状态 = r.签审状态;
        e.完成 = r.完成;
        e.工厂已完成 = r.工厂已完成;
        e.面料情况 = r.面料情况;
        e.辅料情况 = r.辅料情况;
        e.订单备注 = r.订单备注;
        e.备注 = r.备注;
        e.产品类别 = r.产品类别;
        e.产品款式 = r.产品款式;
        e.所属公司 = r.所属公司;
        e.销售金额 = r.销售金额;
        e.更新日期 = DateTime.Now;
        return e;
    }

    private static DdhDetailDto ToDto(订单号表 x) => new(
        x.Id, x.订单号, x.号码类型, x.日期, x.订单来源, x.客户订单号,
        x.客户编号, x.客户简称, x.客户名称, x.产品编号, x.产品名称, x.数量,
        x.目的港, x.下单日期, x.工厂交期, x.船期, x.加工单位, x.操作人,
        x.部门编号, x.部门名称, x.业务员编号, x.业务员名称, x.理单人员, x.工厂,
        x.订单状态, x.签审状态, x.完成, x.工厂已完成, x.面料情况, x.辅料情况, x.订单备注, x.备注,
        x.产品类别, x.产品款式, x.所属公司, x.销售金额);
}
