using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record KhgzListItem(string Uuid, DateTime? 日期, string? 客户简称, string? 成交状态, string? 开发人, string? 市场, string? 采购产品, string? 业务员名称, string? 签审状态, bool? 完成);
public record KhgzDetailDto(string Uuid, DateTime? 日期, string? 客户简称, string? 客户名称, string? 客户等级, string? 来源, string? 联系人, string? 邮箱, string? 联系方式, string? 公司网站, string? 市场, string? 地址, string? 成交状态, string? 采购产品, string? 成交订单, string? 成交时间, string? 成交金额, string? 备注, bool? 已转客户表, string? 开发人, string? 部门名称, string? 业务员名称, string? 客户国别, string? 下单累计金额, string? 下单周期, string? 跟进情况, string? 签审状态, bool? 完成);
public record SaveKhgzRequest(DateTime? 日期, string? 客户简称, string? 客户名称, string? 客户等级, string? 来源, string? 联系人, string? 邮箱, string? 联系方式, string? 公司网站, string? 市场, string? 地址, string? 成交状态, string? 采购产品, string? 成交订单, string? 成交时间, string? 成交金额, string? 备注, string? 开发人, string? 部门名称, string? 业务员名称, string? 客户国别, string? 下单周期, string? 跟进情况);

public class KhgzService
{
    private readonly ZtexScaffoldContext _db;
    public KhgzService(ZtexScaffoldContext db) => _db = db;

    public async Task<PageResult<KhgzListItem>> GetListAsync(int page, int pageSize, string? search, bool? completed)
    {
        var q = _db.客户跟踪表s.AsNoTracking().AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(c => (c.客户简称 != null && c.客户简称.Contains(search)) ||
                (c.客户名称 != null && c.客户名称.Contains(search)) ||
                (c.开发人 != null && c.开发人.Contains(search)));
        if (completed.HasValue) q = q.Where(c => c.完成 == completed.Value);
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(c => c.日期).Skip((page - 1) * pageSize).Take(pageSize)
            .Select(c => new KhgzListItem(c.Uuid, c.日期, c.客户简称, c.成交状态, c.开发人, c.市场, c.采购产品, c.业务员名称, c.签审状态, c.完成))
            .ToListAsync();
        return new PageResult<KhgzListItem>(items, total);
    }

    public async Task<KhgzDetailDto?> GetAsync(string uuid)
    {
        var h = await _db.客户跟踪表s.AsNoTracking().FirstOrDefaultAsync(c => c.Uuid == uuid);
        if (h == null) return null;
        return new KhgzDetailDto(h.Uuid, h.日期, h.客户简称, h.客户名称, h.客户等级, h.来源, h.联系人, h.邮箱, h.联系方式, h.公司网站, h.市场, h.地址, h.成交状态, h.采购产品, h.成交订单, h.成交时间, h.成交金额, h.备注, h.已转客户表, h.开发人, h.部门名称, h.业务员名称, h.客户国别, h.下单累计金额, h.下单周期, h.跟进情况, h.签审状态, h.完成);
    }

    public async Task<KhgzDetailDto> CreateAsync(SaveKhgzRequest req)
    {
        var uuid = Guid.NewGuid().ToString();
        _db.客户跟踪表s.Add(new 客户跟踪表 {
            Uuid = uuid, 日期 = req.日期 ?? DateTime.Today, 客户简称 = req.客户简称,
            客户名称 = req.客户名称, 客户等级 = req.客户等级, 来源 = req.来源, 联系人 = req.联系人,
            邮箱 = req.邮箱, 联系方式 = req.联系方式, 公司网站 = req.公司网站, 市场 = req.市场,
            地址 = req.地址, 成交状态 = req.成交状态, 采购产品 = req.采购产品, 成交订单 = req.成交订单,
            成交时间 = req.成交时间, 成交金额 = req.成交金额, 备注 = req.备注, 开发人 = req.开发人,
            部门名称 = req.部门名称, 业务员名称 = req.业务员名称, 客户国别 = req.客户国别,
            下单周期 = req.下单周期, 跟进情况 = req.跟进情况,
        });
        await _db.SaveChangesAsync();
        return (await GetAsync(uuid))!;
    }

    public async Task<KhgzDetailDto> UpdateAsync(string uuid, SaveKhgzRequest req)
    {
        var h = await _db.客户跟踪表s.FindAsync(uuid) ?? throw new KeyNotFoundException($"UUID {uuid} 不存在");
        h.日期 = req.日期 ?? h.日期; h.客户简称 = req.客户简称; h.客户名称 = req.客户名称;
        h.客户等级 = req.客户等级; h.来源 = req.来源; h.联系人 = req.联系人; h.邮箱 = req.邮箱;
        h.联系方式 = req.联系方式; h.公司网站 = req.公司网站; h.市场 = req.市场; h.地址 = req.地址;
        h.成交状态 = req.成交状态; h.采购产品 = req.采购产品; h.成交订单 = req.成交订单;
        h.成交时间 = req.成交时间; h.成交金额 = req.成交金额; h.备注 = req.备注; h.开发人 = req.开发人;
        h.部门名称 = req.部门名称; h.业务员名称 = req.业务员名称; h.客户国别 = req.客户国别;
        h.下单周期 = req.下单周期; h.跟进情况 = req.跟进情况;
        await _db.SaveChangesAsync();
        return (await GetAsync(uuid))!;
    }

    public async Task DeleteAsync(string uuid)
    {
        var h = await _db.客户跟踪表s.FindAsync(uuid) ?? throw new KeyNotFoundException($"UUID {uuid} 不存在");
        _db.客户跟踪表s.Remove(h);
        await _db.SaveChangesAsync();
    }
}
