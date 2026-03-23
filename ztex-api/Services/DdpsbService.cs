using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record DdpsbListItem(string 评审号, DateTime? 日期, string? 客户简称, string? 客户订单号, string? 产品名称, string? 订单数量, DateTime? 客户要货日期, DateTime? Pmc评审交期, string? 业务员名称, string? 签审状态, bool? 完成);
public record DdpsbDetailDto(string 评审号, DateTime? 日期, string? 客户简称, string? 客户订单号, string? 产品名称, string? 订单数量, DateTime? 评审确认日期, DateTime? 客户下单日期, DateTime? 客户要货日期, DateTime? Pmc评审交期, string? Pmc签名, string? 业务员名称, string? 签审状态, string? 部门名称, bool? 完成, bool? 提交);
public record SaveDdpsbRequest(DateTime? 日期, string? 客户简称, string? 客户订单号, string? 产品名称, string? 订单数量, DateTime? 评审确认日期, DateTime? 客户下单日期, DateTime? 客户要货日期, DateTime? Pmc评审交期, string? Pmc签名, string? 业务员名称, string? 部门名称);

public class DdpsbService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;
    public DdpsbService(ZtexScaffoldContext db, SequenceService seq) { _db = db; _seq = seq; }

    public async Task<PageResult<DdpsbListItem>> GetListAsync(int page, int pageSize, string? search, bool? completed)
    {
        var q = _db.订单评审表s.AsNoTracking().AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(c => c.评审号.Contains(search) || (c.客户简称 != null && c.客户简称.Contains(search)) || (c.客户订单号 != null && c.客户订单号.Contains(search)));
        if (completed.HasValue) q = q.Where(c => c.完成 == completed.Value);
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(c => c.评审号).Skip((page - 1) * pageSize).Take(pageSize)
            .Select(c => new DdpsbListItem(c.评审号, c.日期, c.客户简称, c.客户订单号, c.产品名称, c.订单数量, c.客户要货日期, c.Pmc评审交期, c.业务员名称, c.签审状态, c.完成))
            .ToListAsync();
        return new PageResult<DdpsbListItem>(items, total);
    }

    public async Task<DdpsbDetailDto?> GetAsync(string no)
    {
        var h = await _db.订单评审表s.AsNoTracking().FirstOrDefaultAsync(c => c.评审号 == no);
        if (h == null) return null;
        return new DdpsbDetailDto(h.评审号, h.日期, h.客户简称, h.客户订单号, h.产品名称, h.订单数量, h.评审确认日期, h.客户下单日期, h.客户要货日期, h.Pmc评审交期, h.Pmc签名, h.业务员名称, h.签审状态, h.部门名称, h.完成, h.提交);
    }

    public async Task<string> GetNextNoAsync() => await _seq.GetNextNoAsync("订单评审表", "评审号", "DDPS");

    public async Task<DdpsbDetailDto> CreateAsync(SaveDdpsbRequest req)
    {
        var no = await GetNextNoAsync();
        _db.订单评审表s.Add(new 订单评审表 {
            评审号 = no, 日期 = req.日期 ?? DateTime.Today,
            客户简称 = req.客户简称, 客户订单号 = req.客户订单号, 产品名称 = req.产品名称,
            订单数量 = req.订单数量, 评审确认日期 = req.评审确认日期, 客户下单日期 = req.客户下单日期,
            客户要货日期 = req.客户要货日期, Pmc评审交期 = req.Pmc评审交期, Pmc签名 = req.Pmc签名,
            业务员名称 = req.业务员名称, 部门名称 = req.部门名称,
        });
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<DdpsbDetailDto> UpdateAsync(string no, SaveDdpsbRequest req)
    {
        var h = await _db.订单评审表s.FindAsync(no) ?? throw new KeyNotFoundException($"评审号 {no} 不存在");
        h.日期 = req.日期 ?? h.日期; h.客户简称 = req.客户简称; h.客户订单号 = req.客户订单号;
        h.产品名称 = req.产品名称; h.订单数量 = req.订单数量; h.评审确认日期 = req.评审确认日期;
        h.客户下单日期 = req.客户下单日期; h.客户要货日期 = req.客户要货日期;
        h.Pmc评审交期 = req.Pmc评审交期; h.Pmc签名 = req.Pmc签名;
        h.业务员名称 = req.业务员名称; h.部门名称 = req.部门名称;
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task DeleteAsync(string no)
    {
        var h = await _db.订单评审表s.FindAsync(no) ?? throw new KeyNotFoundException($"评审号 {no} 不存在");
        _db.订单评审表s.Remove(h);
        await _db.SaveChangesAsync();
    }
}
