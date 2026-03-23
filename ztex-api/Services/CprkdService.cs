using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record CprkdListItem(string 入库单号, DateTime? 日期, string? 订单号, string? 仓库名称, string? 品名简述, double? 合计数量, double? 合计金额, string? 制单员名称, string? 签审状态, bool? 完成);
public record CprkdLineDto(int Id, string? 序号, string? 订单号, string? 产品编号, string? 产品名称, string? 产品规格, string? 颜色, double? 数量, string? 数量单位, double? 箱数, double? 含税单价, double? 含税金额, string? 备注);
public record CprkdDetailDto(string 入库单号, DateTime? 日期, string? 产品类型, DateTime? 送货日期, string? 公司抬头, string? 订单号, string? 仓库名称, string? 品名简述, string? 部门名称, string? 制单员名称, double? 合计数量, double? 合计金额, string? 备注, bool? 提交, string? 签审状态, bool? 完成, List<CprkdLineDto> Lines);
public record SaveCprkdLineRequest(string? 序号, string? 订单号, string? 产品编号, string? 产品名称, string? 产品规格, string? 颜色, double? 数量, string? 数量单位, double? 箱数, double? 含税单价, double? 含税金额, string? 备注);
public record SaveCprkdRequest(DateTime? 日期, string? 产品类型, DateTime? 送货日期, string? 公司抬头, string? 订单号, string? 仓库名称, string? 品名简述, string? 部门名称, string? 制单员名称, string? 备注, List<SaveCprkdLineRequest> Lines);

public class CprkdService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;
    public CprkdService(ZtexScaffoldContext db, SequenceService seq) { _db = db; _seq = seq; }

    public async Task<PageResult<CprkdListItem>> GetListAsync(int page, int pageSize, string? search, bool? completed)
    {
        var q = _db.仓库成品入库单s.AsNoTracking().AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(c => c.入库单号.Contains(search) || (c.订单号 != null && c.订单号.Contains(search)) || (c.品名简述 != null && c.品名简述.Contains(search)));
        if (completed.HasValue) q = q.Where(c => c.完成 == completed.Value);
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(c => c.入库单号).Skip((page - 1) * pageSize).Take(pageSize)
            .Select(c => new CprkdListItem(c.入库单号, c.日期, c.订单号, c.仓库名称, c.品名简述, c.合计数量, c.合计金额, c.制单员名称, c.签审状态, c.完成))
            .ToListAsync();
        return new PageResult<CprkdListItem>(items, total);
    }

    public async Task<CprkdDetailDto?> GetAsync(string no)
    {
        var h = await _db.仓库成品入库单s.AsNoTracking().FirstOrDefaultAsync(c => c.入库单号 == no);
        if (h == null) return null;
        var lines = await _db.仓库成品入库单明细s.AsNoTracking().Where(l => l.入库单号 == no).OrderBy(l => l.序号)
            .Select(l => new CprkdLineDto(l.Id, l.序号, l.订单号, l.产品编号, l.产品名称, l.产品规格, l.颜色, l.数量, l.数量单位, l.箱数, l.含税单价, l.含税金额, l.备注))
            .ToListAsync();
        return new CprkdDetailDto(h.入库单号, h.日期, h.产品类型, h.送货日期, h.公司抬头, h.订单号, h.仓库名称, h.品名简述, h.部门名称, h.制单员名称, h.合计数量, h.合计金额, h.备注, h.提交, h.签审状态, h.完成, lines);
    }

    public async Task<string> GetNextNoAsync() => await _seq.GetNextNoAsync("仓库成品入库单", "入库单号", "CPRK");

    public async Task<CprkdDetailDto> CreateAsync(SaveCprkdRequest req)
    {
        var no = await GetNextNoAsync();
        _db.仓库成品入库单s.Add(new 仓库成品入库单
        {
            入库单号 = no,
            日期 = req.日期 ?? DateTime.Today,
            产品类型 = req.产品类型 ?? "成品",
            送货日期 = req.送货日期,
            公司抬头 = req.公司抬头,
            订单号 = req.订单号,
            仓库名称 = req.仓库名称,
            品名简述 = req.品名简述,
            部门名称 = req.部门名称,
            制单员名称 = req.制单员名称,
            备注 = req.备注,
            合计数量 = req.Lines.Sum(l => l.数量 ?? 0),
            合计金额 = req.Lines.Sum(l => l.含税金额 ?? 0),
        });
        _db.仓库成品入库单明细s.AddRange(req.Lines.Select((l, i) => new 仓库成品入库单明细
        {
            Rkuuid = Guid.NewGuid().ToString(),
            入库单号 = no,
            序号 = l.序号 ?? (i + 1).ToString(),
            订单号 = l.订单号,
            产品编号 = l.产品编号,
            产品名称 = l.产品名称,
            产品规格 = l.产品规格,
            颜色 = l.颜色,
            数量 = l.数量,
            数量单位 = l.数量单位,
            箱数 = l.箱数,
            含税单价 = l.含税单价,
            含税金额 = l.含税金额 ?? ((l.数量 ?? 0) * (l.含税单价 ?? 0)),
            备注 = l.备注,
        }));
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<CprkdDetailDto> UpdateAsync(string no, SaveCprkdRequest req)
    {
        var h = await _db.仓库成品入库单s.FindAsync(no) ?? throw new KeyNotFoundException($"入库单号 {no} 不存在");
        h.日期 = req.日期 ?? h.日期;
        h.产品类型 = req.产品类型 ?? h.产品类型;
        h.送货日期 = req.送货日期;
        h.公司抬头 = req.公司抬头;
        h.订单号 = req.订单号;
        h.仓库名称 = req.仓库名称;
        h.品名简述 = req.品名简述;
        h.部门名称 = req.部门名称;
        h.制单员名称 = req.制单员名称;
        h.备注 = req.备注;
        h.合计数量 = req.Lines.Sum(l => l.数量 ?? 0);
        h.合计金额 = req.Lines.Sum(l => l.含税金额 ?? 0);
        _db.仓库成品入库单明细s.RemoveRange(_db.仓库成品入库单明细s.Where(l => l.入库单号 == no));
        _db.仓库成品入库单明细s.AddRange(req.Lines.Select((l, i) => new 仓库成品入库单明细
        {
            Rkuuid = Guid.NewGuid().ToString(),
            入库单号 = no,
            序号 = l.序号 ?? (i + 1).ToString(),
            订单号 = l.订单号,
            产品编号 = l.产品编号,
            产品名称 = l.产品名称,
            产品规格 = l.产品规格,
            颜色 = l.颜色,
            数量 = l.数量,
            数量单位 = l.数量单位,
            箱数 = l.箱数,
            含税单价 = l.含税单价,
            含税金额 = l.含税金额 ?? ((l.数量 ?? 0) * (l.含税单价 ?? 0)),
            备注 = l.备注,
        }));
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task DeleteAsync(string no)
    {
        var h = await _db.仓库成品入库单s.FindAsync(no) ?? throw new KeyNotFoundException($"入库单号 {no} 不存在");
        _db.仓库成品入库单明细s.RemoveRange(_db.仓库成品入库单明细s.Where(l => l.入库单号 == no));
        _db.仓库成品入库单s.Remove(h);
        await _db.SaveChangesAsync();
    }
}
