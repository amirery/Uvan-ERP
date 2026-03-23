using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record FhsqdListItem(string 申请单号, DateTime? 日期, string? 买方简称, string? 商品描述, double? 合计数量, double? 合计金额, string? 申请人, string? 业务员名称, string? 签审状态, bool? 完成);
public record FhsqdLineDto(int Id, string? 序号, string? 订单号, string? 产品编号, string? 产品名称, string? 产品规格, string? 颜色, string? 数量单位, double? 出货数量, double? 单价, double? 金额, string? 备注);
public record FhsqdDetailDto(string 申请单号, DateTime? 日期, string? 买方简称, string? 买方名称, string? 商品描述, double? 合计数量, double? 合计金额, string? 申请人, string? 备注, string? 部门名称, string? 业务员名称, string? 卖方简称, bool? 提交, string? 签审状态, bool? 完成, List<FhsqdLineDto> Lines);
public record SaveFhsqdLineRequest(string? 序号, string? 订单号, string? 产品编号, string? 产品名称, string? 产品规格, string? 颜色, string? 数量单位, double? 出货数量, double? 单价, double? 金额, string? 备注);
public record SaveFhsqdRequest(DateTime? 日期, string? 买方简称, string? 买方名称, string? 商品描述, string? 申请人, string? 备注, string? 部门名称, string? 业务员名称, string? 卖方简称, List<SaveFhsqdLineRequest> Lines);

public class FhsqdService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;
    public FhsqdService(ZtexScaffoldContext db, SequenceService seq) { _db = db; _seq = seq; }

    public async Task<PageResult<FhsqdListItem>> GetListAsync(int page, int pageSize, string? search, bool? completed)
    {
        var q = _db.发货申请单s.AsNoTracking().AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(c => c.申请单号.Contains(search) || (c.买方简称 != null && c.买方简称.Contains(search)));
        if (completed.HasValue) q = q.Where(c => c.完成 == completed.Value);
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(c => c.申请单号).Skip((page - 1) * pageSize).Take(pageSize)
            .Select(c => new FhsqdListItem(c.申请单号, c.日期, c.买方简称, c.商品描述, c.合计数量, c.合计金额, c.申请人, c.业务员名称, c.签审状态, c.完成))
            .ToListAsync();
        return new PageResult<FhsqdListItem>(items, total);
    }

    public async Task<FhsqdDetailDto?> GetAsync(string no)
    {
        var h = await _db.发货申请单s.AsNoTracking().FirstOrDefaultAsync(c => c.申请单号 == no);
        if (h == null) return null;
        var lines = await _db.发货申请单明细s.AsNoTracking().Where(l => l.申请单号 == no).OrderBy(l => l.序号)
            .Select(l => new FhsqdLineDto(l.Id, l.序号, l.订单号, l.产品编号, l.产品名称, l.产品规格, l.颜色, l.数量单位, l.出货数量, l.单价, l.金额, l.备注))
            .ToListAsync();
        return new FhsqdDetailDto(h.申请单号, h.日期, h.买方简称, h.买方名称, h.商品描述, h.合计数量, h.合计金额, h.申请人, h.备注, h.部门名称, h.业务员名称, h.卖方简称, h.提交, h.签审状态, h.完成, lines);
    }

    public async Task<string> GetNextNoAsync() => await _seq.GetNextNoAsync("发货申请单", "申请单号", "FHSQ");

    public async Task<FhsqdDetailDto> CreateAsync(SaveFhsqdRequest req)
    {
        var no = await GetNextNoAsync();
        _db.发货申请单s.Add(new 发货申请单 {
            申请单号 = no, 日期 = req.日期 ?? DateTime.Today, 买方简称 = req.买方简称,
            买方名称 = req.买方名称, 商品描述 = req.商品描述, 申请人 = req.申请人, 备注 = req.备注,
            部门名称 = req.部门名称, 业务员名称 = req.业务员名称, 卖方简称 = req.卖方简称,
            合计数量 = req.Lines.Sum(l => l.出货数量 ?? 0),
            合计金额 = req.Lines.Sum(l => l.金额 ?? 0),
        });
        _db.发货申请单明细s.AddRange(req.Lines.Select((l, i) => new 发货申请单明细 {
            申请单号 = no, 序号 = l.序号 ?? (i + 1).ToString(),
            Htmxuuid = Guid.NewGuid().ToString(),
            订单号 = l.订单号, 产品编号 = l.产品编号, 产品名称 = l.产品名称,
            产品规格 = l.产品规格, 颜色 = l.颜色, 数量单位 = l.数量单位,
            出货数量 = l.出货数量, 单价 = l.单价,
            金额 = l.金额 ?? ((l.出货数量 ?? 0) * (l.单价 ?? 0)), 备注 = l.备注,
        }));
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<FhsqdDetailDto> UpdateAsync(string no, SaveFhsqdRequest req)
    {
        var h = await _db.发货申请单s.FindAsync(no) ?? throw new KeyNotFoundException($"申请单号 {no} 不存在");
        h.日期 = req.日期 ?? h.日期; h.买方简称 = req.买方简称; h.买方名称 = req.买方名称;
        h.商品描述 = req.商品描述; h.申请人 = req.申请人; h.备注 = req.备注;
        h.部门名称 = req.部门名称; h.业务员名称 = req.业务员名称; h.卖方简称 = req.卖方简称;
        h.合计数量 = req.Lines.Sum(l => l.出货数量 ?? 0);
        h.合计金额 = req.Lines.Sum(l => l.金额 ?? 0);
        _db.发货申请单明细s.RemoveRange(_db.发货申请单明细s.Where(l => l.申请单号 == no));
        _db.发货申请单明细s.AddRange(req.Lines.Select((l, i) => new 发货申请单明细 {
            申请单号 = no, 序号 = l.序号 ?? (i + 1).ToString(),
            Htmxuuid = Guid.NewGuid().ToString(),
            订单号 = l.订单号, 产品编号 = l.产品编号, 产品名称 = l.产品名称,
            产品规格 = l.产品规格, 颜色 = l.颜色, 数量单位 = l.数量单位,
            出货数量 = l.出货数量, 单价 = l.单价,
            金额 = l.金额 ?? ((l.出货数量 ?? 0) * (l.单价 ?? 0)), 备注 = l.备注,
        }));
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task DeleteAsync(string no)
    {
        var h = await _db.发货申请单s.FindAsync(no) ?? throw new KeyNotFoundException($"申请单号 {no} 不存在");
        _db.发货申请单明细s.RemoveRange(_db.发货申请单明细s.Where(l => l.申请单号 == no));
        _db.发货申请单s.Remove(h);
        await _db.SaveChangesAsync();
    }
}
