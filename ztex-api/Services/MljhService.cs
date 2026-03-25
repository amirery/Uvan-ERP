using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record MljhListItem(
    string 计划号, string? 订单号, DateTime? 日期, string? 部门名称,
    string? 业务员名称, string? 客户订单号, string? 客户简称, string? 产品名称,
    DateTime? 工厂交期, string? 操作人, bool? 提交, string? 签审状态,
    DateTime? 下单日期, string? 数量, string? 加工单位, bool? 完成);

public record MljhLineDto(
    string 序号, string? 工序, string? 工厂简称, string? 产品编号, string? 产品名称,
    string? 产品规格, string? 克重, string? 门幅, string? 颜色,
    DateOnly? 预计完成时间, DateTime? 实际完成时间,
    double? 计划用量, string? 数量单位, double? 坯布需用量, double? 坯布实发,
    double? 产品数量, double? 进仓数, double? 出仓数, string? 备注);

public record MljhDetailDto(
    string 计划号, string? 订单号, DateTime? 日期, string? 部门名称,
    string? 业务员名称, string? 签审状态, bool? 提交, bool? 完成,
    List<MljhLineDto> Lines);

public record SaveMljhLineRequest(
    string? 序号, string? 工序, string? 工厂简称, string? 产品编号, string? 产品名称,
    string? 产品规格, string? 克重, string? 门幅, string? 颜色,
    DateOnly? 预计完成时间, DateTime? 实际完成时间,
    double? 计划用量, string? 数量单位, double? 坯布需用量, double? 坯布实发,
    double? 产品数量, double? 进仓数, double? 出仓数, string? 备注);

public record SaveMljhRequest(
    string? 订单号, DateTime? 日期, string? 部门名称, string? 业务员名称,
    List<SaveMljhLineRequest> Lines);

public class MljhService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;

    public MljhService(ZtexScaffoldContext db, SequenceService seq)
    {
        _db = db;
        _seq = seq;
    }

    public async Task<PageResult<MljhListItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.面料计划views.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x => x.计划号.Contains(search)
                || (x.订单号 != null && x.订单号.Contains(search))
                || (x.客户简称 != null && x.客户简称.Contains(search))
                || (x.产品名称 != null && x.产品名称.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(x => x.日期)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new MljhListItem(x.计划号, x.订单号, x.日期, x.部门名称,
                x.业务员名称, x.客户订单号, x.客户简称, x.产品名称,
                x.工厂交期, x.操作人, x.提交, x.签审状态,
                x.下单日期, x.数量, x.加工单位, x.完成))
            .ToListAsync();
        return new PageResult<MljhListItem>(items, total);
    }

    public async Task<MljhDetailDto?> GetAsync(string no)
    {
        var h = await _db.面料计划s.FirstOrDefaultAsync(x => x.计划号 == no);
        if (h == null) return null;
        var lines = await _db.面料计划明细s.Where(x => x.计划号 == no).OrderBy(x => x.序号)
            .Select(x => new MljhLineDto(x.序号, x.工序, x.工厂简称, x.产品编号, x.产品名称,
                x.产品规格, x.克重, x.门幅, x.颜色,
                x.预计完成时间, x.实际完成时间,
                x.计划用量, x.数量单位, x.坯布需用量, x.坯布实发,
                x.产品数量, x.进仓数, x.出仓数, x.备注))
            .ToListAsync();
        return new MljhDetailDto(h.计划号, h.订单号, h.日期, h.部门名称,
            h.业务员名称, h.签审状态, h.提交, h.完成, lines);
    }

    public async Task<string> GetNextNoAsync() =>
        await _seq.GetNextNoAsync("面料计划", "计划号", "ML");

    public async Task<MljhDetailDto> CreateAsync(SaveMljhRequest req)
    {
        var no = await GetNextNoAsync();
        var h = new 面料计划 { 计划号 = no };
        CopyHeader(h, req);
        _db.面料计划s.Add(h);
        AddLines(no, req.Lines);
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<MljhDetailDto?> UpdateAsync(string no, SaveMljhRequest req)
    {
        var h = await _db.面料计划s.FirstOrDefaultAsync(x => x.计划号 == no);
        if (h == null) return null;
        CopyHeader(h, req);
        var old = await _db.面料计划明细s.Where(x => x.计划号 == no).ToListAsync();
        _db.面料计划明细s.RemoveRange(old);
        AddLines(no, req.Lines);
        await _db.SaveChangesAsync();
        return await GetAsync(no);
    }

    public async Task<bool> DeleteAsync(string no)
    {
        var h = await _db.面料计划s.FirstOrDefaultAsync(x => x.计划号 == no);
        if (h == null) return false;
        var lines = await _db.面料计划明细s.Where(x => x.计划号 == no).ToListAsync();
        _db.面料计划明细s.RemoveRange(lines);
        _db.面料计划s.Remove(h);
        await _db.SaveChangesAsync();
        return true;
    }

    private static void CopyHeader(面料计划 h, SaveMljhRequest req)
    {
        h.订单号 = req.订单号;
        h.日期 = req.日期;
        h.部门名称 = req.部门名称;
        h.业务员名称 = req.业务员名称;
    }

    private void AddLines(string no, List<SaveMljhLineRequest> lines)
    {
        for (int i = 0; i < lines.Count; i++)
        {
            var l = lines[i];
            _db.面料计划明细s.Add(new 面料计划明细
            {
                计划号 = no,
                序号 = string.IsNullOrWhiteSpace(l.序号) ? (i + 1).ToString() : l.序号,
                工序 = l.工序,
                工厂简称 = l.工厂简称,
                产品编号 = l.产品编号,
                产品名称 = l.产品名称,
                产品规格 = l.产品规格,
                克重 = l.克重,
                门幅 = l.门幅,
                颜色 = l.颜色,
                预计完成时间 = l.预计完成时间,
                实际完成时间 = l.实际完成时间,
                计划用量 = l.计划用量,
                数量单位 = l.数量单位,
                坯布需用量 = l.坯布需用量,
                坯布实发 = l.坯布实发,
                产品数量 = l.产品数量,
                进仓数 = l.进仓数,
                出仓数 = l.出仓数,
                备注 = l.备注,
            });
        }
    }
}
