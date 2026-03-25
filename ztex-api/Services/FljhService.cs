using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record FljhListItem(
    string 计划号, string? 订单号, DateTime? 日期, string? 部门名称,
    string? 业务员名称, string? 客户订单号, string? 客户简称, string? 产品名称,
    DateTime? 工厂交期, string? 操作人, bool? 提交, string? 签审状态,
    DateTime? 下单日期, string? 数量, string? 加工单位);

public record FljhLineDto(
    string 序号, string? 供应商, string? 辅料大类, string? 产品编号, string? 产品名称,
    string? 产品规格, string? 外型尺寸, string? 颜色, string? 克重,
    DateOnly? 预计完成时间, DateTime? 实际完成时间,
    double? 件数, double? 下单总数量, string? 数量单位,
    double? 实际进仓数量, double? 实际出仓数量, string? 备注);

public record FljhDetailDto(
    string 计划号, string? 订单号, DateTime? 日期, string? 部门名称,
    string? 业务员名称, string? 备注, string? 签审状态, bool? 提交,
    List<FljhLineDto> Lines);

public record SaveFljhLineRequest(
    string? 序号, string? 供应商, string? 辅料大类, string? 产品编号, string? 产品名称,
    string? 产品规格, string? 外型尺寸, string? 颜色, string? 克重,
    DateOnly? 预计完成时间, DateTime? 实际完成时间,
    double? 件数, double? 下单总数量, string? 数量单位,
    double? 实际进仓数量, double? 实际出仓数量, string? 备注);

public record SaveFljhRequest(
    string? 订单号, DateTime? 日期, string? 部门名称, string? 业务员名称, string? 备注,
    List<SaveFljhLineRequest> Lines);

public class FljhService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;

    public FljhService(ZtexScaffoldContext db, SequenceService seq)
    {
        _db = db;
        _seq = seq;
    }

    public async Task<PageResult<FljhListItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.辅料计划主表views.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x => x.计划号.Contains(search)
                || (x.订单号 != null && x.订单号.Contains(search))
                || (x.客户简称 != null && x.客户简称.Contains(search))
                || (x.产品名称 != null && x.产品名称.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(x => x.日期)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new FljhListItem(x.计划号, x.订单号, x.日期, x.部门名称,
                x.业务员名称, x.客户订单号, x.客户简称, x.产品名称,
                x.工厂交期, x.操作人, x.提交, x.签审状态,
                x.下单日期, x.数量, x.加工单位))
            .ToListAsync();
        return new PageResult<FljhListItem>(items, total);
    }

    public async Task<FljhDetailDto?> GetAsync(string no)
    {
        var h = await _db.辅料计划主表s.FirstOrDefaultAsync(x => x.计划号 == no);
        if (h == null) return null;
        var lines = await _db.辅料计划明细s.Where(x => x.计划号 == no).OrderBy(x => x.序号)
            .Select(x => new FljhLineDto(x.序号, x.供应商, x.辅料大类, x.产品编号, x.产品名称,
                x.产品规格, x.外型尺寸, x.颜色, x.克重,
                x.预计完成时间, x.实际完成时间,
                x.件数, x.下单总数量, x.数量单位,
                x.实际进仓数量, x.实际出仓数量, x.备注))
            .ToListAsync();
        return new FljhDetailDto(h.计划号, h.订单号, h.日期, h.部门名称,
            h.业务员名称, h.备注, h.签审状态, h.提交, lines);
    }

    public async Task<string> GetNextNoAsync() =>
        await _seq.GetNextNoAsync("辅料计划", "计划号", "FL");

    public async Task<FljhDetailDto> CreateAsync(SaveFljhRequest req)
    {
        var no = await GetNextNoAsync();
        var h = new 辅料计划主表 { 计划号 = no };
        CopyHeader(h, req);
        _db.辅料计划主表s.Add(h);
        AddLines(no, req.Lines);
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<FljhDetailDto?> UpdateAsync(string no, SaveFljhRequest req)
    {
        var h = await _db.辅料计划主表s.FirstOrDefaultAsync(x => x.计划号 == no);
        if (h == null) return null;
        CopyHeader(h, req);
        var old = await _db.辅料计划明细s.Where(x => x.计划号 == no).ToListAsync();
        _db.辅料计划明细s.RemoveRange(old);
        AddLines(no, req.Lines);
        await _db.SaveChangesAsync();
        return await GetAsync(no);
    }

    public async Task<bool> DeleteAsync(string no)
    {
        var h = await _db.辅料计划主表s.FirstOrDefaultAsync(x => x.计划号 == no);
        if (h == null) return false;
        var lines = await _db.辅料计划明细s.Where(x => x.计划号 == no).ToListAsync();
        _db.辅料计划明细s.RemoveRange(lines);
        _db.辅料计划主表s.Remove(h);
        await _db.SaveChangesAsync();
        return true;
    }

    private static void CopyHeader(辅料计划主表 h, SaveFljhRequest req)
    {
        h.订单号 = req.订单号;
        h.日期 = req.日期;
        h.部门名称 = req.部门名称;
        h.业务员名称 = req.业务员名称;
        h.备注 = req.备注;
    }

    private void AddLines(string no, List<SaveFljhLineRequest> lines)
    {
        for (int i = 0; i < lines.Count; i++)
        {
            var l = lines[i];
            _db.辅料计划明细s.Add(new 辅料计划明细
            {
                计划号 = no,
                序号 = string.IsNullOrWhiteSpace(l.序号) ? (i + 1).ToString() : l.序号,
                供应商 = l.供应商,
                辅料大类 = l.辅料大类,
                产品编号 = l.产品编号,
                产品名称 = l.产品名称,
                产品规格 = l.产品规格,
                外型尺寸 = l.外型尺寸,
                颜色 = l.颜色,
                克重 = l.克重,
                预计完成时间 = l.预计完成时间,
                实际完成时间 = l.实际完成时间,
                件数 = l.件数,
                下单总数量 = l.下单总数量,
                数量单位 = l.数量单位,
                实际进仓数量 = l.实际进仓数量,
                实际出仓数量 = l.实际出仓数量,
                备注 = l.备注,
            });
        }
    }
}
