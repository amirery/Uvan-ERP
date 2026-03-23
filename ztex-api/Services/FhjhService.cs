using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record FhjhListItem(string 计划号, DateTime? 日期, string? 买方简称, string? 商品描述, double? 合计数量, double? 合计金额, string? 业务员, string? 签审状态, bool? 完成);
public record FhjhLineDto(int Id, string? 序号, string? 订单号, string? 产品编号, string? 产品名称, string? 产品规格, string? 颜色, string? 数量单位, double? 数量, double? 单价, double? 金额, double? 箱数, string? 备注);
public record FhjhDetailDto(string 计划号, DateTime? 日期, string? 销售类型, string? 发票号, DateTime? 发货日期, string? 订单号, string? 所属公司, string? 买方简称, string? 买方名称, string? 商品描述, double? 合计数量, string? 币别, double? 合计金额, string? 业务员, string? 制单员名称, bool? 提交, string? 签审状态, bool? 完成, string? 备注, List<FhjhLineDto> Lines);
public record SaveFhjhLineRequest(string? 序号, string? 订单号, string? 产品编号, string? 产品名称, string? 产品规格, string? 颜色, string? 数量单位, double? 数量, double? 单价, double? 金额, double? 箱数, string? 备注);
public record SaveFhjhRequest(DateTime? 日期, string? 销售类型, string? 发票号, DateTime? 发货日期, string? 订单号, string? 所属公司, string? 买方简称, string? 买方名称, string? 商品描述, string? 币别, string? 业务员, string? 制单员名称, string? 备注, List<SaveFhjhLineRequest> Lines);

public class FhjhService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;
    public FhjhService(ZtexScaffoldContext db, SequenceService seq) { _db = db; _seq = seq; }

    public async Task<PageResult<FhjhListItem>> GetListAsync(int page, int pageSize, string? search, bool? completed)
    {
        var q = _db.发货计划s.AsNoTracking().AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(c => c.计划号.Contains(search) || (c.买方简称 != null && c.买方简称.Contains(search)) || (c.商品描述 != null && c.商品描述.Contains(search)));
        if (completed.HasValue) q = q.Where(c => c.完成 == completed.Value);
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(c => c.计划号).Skip((page - 1) * pageSize).Take(pageSize)
            .Select(c => new FhjhListItem(c.计划号, c.日期, c.买方简称, c.商品描述, c.合计数量, c.合计金额, c.业务员, c.签审状态, c.完成))
            .ToListAsync();
        return new PageResult<FhjhListItem>(items, total);
    }

    public async Task<FhjhDetailDto?> GetAsync(string no)
    {
        var h = await _db.发货计划s.AsNoTracking().FirstOrDefaultAsync(c => c.计划号 == no);
        if (h == null) return null;
        var lines = await _db.发货计划明细s.AsNoTracking().Where(l => l.计划号 == no).OrderBy(l => l.序号)
            .Select(l => new FhjhLineDto(l.Id, l.序号, l.订单号, l.产品编号, l.产品名称, l.产品规格, l.颜色, l.数量单位, l.数量, l.单价, l.金额, l.箱数, l.备注))
            .ToListAsync();
        return new FhjhDetailDto(h.计划号, h.日期, h.销售类型, h.发票号, h.发货日期, h.订单号, h.所属公司, h.买方简称, h.买方名称, h.商品描述, h.合计数量, h.币别, h.合计金额, h.业务员, h.制单员名称, h.提交, h.签审状态, h.完成, h.备注, lines);
    }

    public async Task<string> GetNextNoAsync() => await _seq.GetNextNoAsync("发货计划", "计划号", "FHJH");

    public async Task<FhjhDetailDto> CreateAsync(SaveFhjhRequest req)
    {
        var no = await GetNextNoAsync();
        var totalQty = req.Lines.Sum(l => l.数量 ?? 0);
        var totalAmt = req.Lines.Sum(l => l.金额 ?? 0);
        _db.发货计划s.Add(new 发货计划
        {
            计划号 = no, 日期 = req.日期 ?? DateTime.Today, 销售类型 = req.销售类型, 发票号 = req.发票号,
            发货日期 = req.发货日期, 订单号 = req.订单号, 所属公司 = req.所属公司,
            买方简称 = req.买方简称, 买方名称 = req.买方名称, 商品描述 = req.商品描述,
            合计数量 = totalQty, 币别 = req.币别, 合计金额 = totalAmt,
            业务员 = req.业务员, 制单员名称 = req.制单员名称, 备注 = req.备注,
        });
        AddLines(no, req.Lines);
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<FhjhDetailDto> UpdateAsync(string no, SaveFhjhRequest req)
    {
        var h = await _db.发货计划s.FindAsync(no) ?? throw new KeyNotFoundException($"计划号 {no} 不存在");
        var totalQty = req.Lines.Sum(l => l.数量 ?? 0);
        var totalAmt = req.Lines.Sum(l => l.金额 ?? 0);
        h.日期 = req.日期; h.销售类型 = req.销售类型; h.发票号 = req.发票号;
        h.发货日期 = req.发货日期; h.订单号 = req.订单号; h.所属公司 = req.所属公司;
        h.买方简称 = req.买方简称; h.买方名称 = req.买方名称; h.商品描述 = req.商品描述;
        h.合计数量 = totalQty; h.币别 = req.币别; h.合计金额 = totalAmt;
        h.业务员 = req.业务员; h.制单员名称 = req.制单员名称; h.备注 = req.备注;
        var old = await _db.发货计划明细s.Where(l => l.计划号 == no).ToListAsync();
        _db.发货计划明细s.RemoveRange(old);
        AddLines(no, req.Lines);
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task DeleteAsync(string no)
    {
        var h = await _db.发货计划s.FindAsync(no) ?? throw new KeyNotFoundException($"计划号 {no} 不存在");
        var lines = await _db.发货计划明细s.Where(l => l.计划号 == no).ToListAsync();
        _db.发货计划明细s.RemoveRange(lines);
        _db.发货计划s.Remove(h);
        await _db.SaveChangesAsync();
    }

    private void AddLines(string no, List<SaveFhjhLineRequest> lines)
    {
        for (int i = 0; i < lines.Count; i++)
        {
            var l = lines[i];
            _db.发货计划明细s.Add(new 发货计划明细
            {
                计划号 = no,
                序号 = string.IsNullOrWhiteSpace(l.序号) ? (i + 1).ToString() : l.序号,
                Fhjhuuid = Guid.NewGuid().ToString(),
                订单号 = l.订单号,
                产品编号 = l.产品编号,
                产品名称 = l.产品名称,
                产品规格 = l.产品规格,
                颜色 = l.颜色,
                数量单位 = l.数量单位,
                数量 = l.数量,
                单价 = l.单价,
                金额 = l.金额,
                箱数 = l.箱数,
                备注 = l.备注,
            });
        }
    }
}
