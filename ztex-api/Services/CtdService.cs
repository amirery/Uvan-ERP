using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record CtdListItem(
    string 生产传递单号, DateTime? 日期, string? 订单号, string? 客户订单号,
    string? 产品名称, string? 总数量, DateTime? 交货日期,
    string? 业务员名称, string? 部门名称, bool? 审批ok, string? 签审状态, bool? 完成);

public record CtdLineDto(
    string 序号, string 产品编号, string? 产品名称, string? 颜色,
    string? 产品规格, double? 数量, string? 数量单位,
    double? 裁剪数, double? 缝纫数, double? 检验数, double? 包装数,
    double? 箱数, double? 装箱数量, string? 备注);

public record CtdDetailDto(
    string 生产传递单号, DateTime? 日期, string? 订单号, string? 客户订单号,
    string? 产品名称, string? 总数量, DateTime? 下单日期, DateTime? 交货日期,
    DateTime? 胚布日期, DateTime? 色胚日期, DateTime? 辅料日期,
    string? 面料要求, string? 面布, string? 辅料明细, string? 包装要求,
    string? 做工要求, string? 备注,
    string? 业务员名称, string? 部门名称, string? 生产工厂,
    bool? 审批ok, string? 签审状态, bool? 完成,
    List<CtdLineDto> Lines);

public record SaveCtdLineRequest(
    string? 序号, string? 产品编号, string? 产品名称, string? 颜色,
    string? 产品规格, double? 数量, string? 数量单位,
    double? 裁剪数, double? 缝纫数, double? 检验数, double? 包装数,
    double? 箱数, double? 装箱数量, string? 备注);

public record SaveCtdRequest(
    DateTime? 日期, string? 订单号, string? 客户订单号, string? 产品名称,
    string? 总数量, DateTime? 下单日期, DateTime? 交货日期,
    DateTime? 胚布日期, DateTime? 色胚日期, DateTime? 辅料日期,
    string? 面料要求, string? 面布, string? 辅料明细, string? 包装要求,
    string? 做工要求, string? 备注,
    string? 业务员名称, string? 部门名称, string? 生产工厂,
    List<SaveCtdLineRequest> Lines);

public class CtdService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;

    public CtdService(ZtexScaffoldContext db, SequenceService seq)
    {
        _db = db;
        _seq = seq;
    }

    public async Task<PageResult<CtdListItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.生产传递单s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x => x.生产传递单号.Contains(search) || (x.订单号 != null && x.订单号.Contains(search)) || (x.产品名称 != null && x.产品名称.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(x => x.Id)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new CtdListItem(x.生产传递单号, x.日期, x.订单号, x.客户订单号, x.产品名称, x.总数量, x.交货日期, x.业务员名称, x.部门名称, x.审批ok, x.签审状态, x.完成))
            .ToListAsync();
        return new PageResult<CtdListItem>(items, total);
    }

    public async Task<CtdDetailDto?> GetAsync(string no)
    {
        var h = await _db.生产传递单s.FirstOrDefaultAsync(x => x.生产传递单号 == no);
        if (h == null) return null;
        var lines = await _db.生产传递单明细s.Where(x => x.生产传递单号 == no).OrderBy(x => x.序号)
            .Select(x => new CtdLineDto(x.序号, x.产品编号, x.产品名称, x.颜色, x.产品规格, x.数量, x.数量单位, x.裁剪数, x.缝纫数, x.检验数, x.包装数, x.箱数, x.装箱数量, x.备注))
            .ToListAsync();
        return new CtdDetailDto(h.生产传递单号, h.日期, h.订单号, h.客户订单号, h.产品名称, h.总数量, h.下单日期, h.交货日期, h.胚布日期, h.色胚日期, h.辅料日期, h.面料要求, h.面布, h.辅料明细, h.包装要求, h.做工要求, h.备注, h.业务员名称, h.部门名称, h.生产工厂, h.审批ok, h.签审状态, h.完成, lines);
    }

    public async Task<string> GetNextNoAsync() =>
        await _seq.GetNextNoAsync("生产传递单", "生产传递单号", "CTD");

    public async Task<CtdDetailDto> CreateAsync(SaveCtdRequest req)
    {
        var no = await GetNextNoAsync();
        var h = MapHeader(no, req);
        _db.生产传递单s.Add(h);
        AddLines(no, req.Lines);
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<CtdDetailDto?> UpdateAsync(string no, SaveCtdRequest req)
    {
        var h = await _db.生产传递单s.FirstOrDefaultAsync(x => x.生产传递单号 == no);
        if (h == null) return null;
        CopyHeader(h, req);
        var old = await _db.生产传递单明细s.Where(x => x.生产传递单号 == no).ToListAsync();
        _db.生产传递单明细s.RemoveRange(old);
        AddLines(no, req.Lines);
        await _db.SaveChangesAsync();
        return await GetAsync(no);
    }

    public async Task<bool> DeleteAsync(string no)
    {
        var h = await _db.生产传递单s.FirstOrDefaultAsync(x => x.生产传递单号 == no);
        if (h == null) return false;
        var lines = await _db.生产传递单明细s.Where(x => x.生产传递单号 == no).ToListAsync();
        _db.生产传递单明细s.RemoveRange(lines);
        _db.生产传递单s.Remove(h);
        await _db.SaveChangesAsync();
        return true;
    }

    private static 生产传递单 MapHeader(string no, SaveCtdRequest req)
    {
        var h = new 生产传递单 { 生产传递单号 = no };
        CopyHeader(h, req);
        return h;
    }

    private static void CopyHeader(生产传递单 h, SaveCtdRequest req)
    {
        h.日期 = req.日期;
        h.订单号 = req.订单号;
        h.客户订单号 = req.客户订单号;
        h.产品名称 = req.产品名称;
        h.总数量 = req.总数量;
        h.下单日期 = req.下单日期;
        h.交货日期 = req.交货日期;
        h.胚布日期 = req.胚布日期;
        h.色胚日期 = req.色胚日期;
        h.辅料日期 = req.辅料日期;
        h.面料要求 = req.面料要求;
        h.面布 = req.面布;
        h.辅料明细 = req.辅料明细;
        h.包装要求 = req.包装要求;
        h.做工要求 = req.做工要求;
        h.备注 = req.备注;
        h.业务员名称 = req.业务员名称;
        h.部门名称 = req.部门名称;
        h.生产工厂 = req.生产工厂;
        h.更新日期 = DateTime.Now;
    }

    private void AddLines(string no, List<SaveCtdLineRequest> lines)
    {
        for (int i = 0; i < lines.Count; i++)
        {
            var l = lines[i];
            _db.生产传递单明细s.Add(new 生产传递单明细
            {
                生产传递单号 = no,
                序号 = string.IsNullOrWhiteSpace(l.序号) ? (i + 1).ToString() : l.序号,
                产品编号 = l.产品编号 ?? "",
                产品名称 = l.产品名称,
                颜色 = l.颜色,
                产品规格 = l.产品规格,
                数量 = l.数量,
                数量单位 = l.数量单位,
                裁剪数 = l.裁剪数,
                缝纫数 = l.缝纫数,
                检验数 = l.检验数,
                包装数 = l.包装数,
                箱数 = l.箱数,
                装箱数量 = l.装箱数量,
                备注 = l.备注,
            });
        }
    }
}
