using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record FlcgListItem(
    string 采购编号, string? 订单号, DateTime? 日期, string? 工厂简称,
    string? 部门名称, string? 业务员名称, DateTime? 交货日期, bool? 审核ok);

public record FlcgLineDto(
    string 序号, string? 产品编号, string? 产品名称, string? 产品规格,
    double? 数量, string? 数量单位, double? 单价, double? 总金额, string? 质量要求);

public record FlcgDetailDto(
    string 采购编号, string? 订单号, DateTime? 日期, DateTime? 交货日期,
    string? 送货地点, string? 工厂编号, string? 工厂简称, string? 生产单位,
    string? 联系人, string? 联系电话, string? 下单人, string? 审核人,
    string? 部门名称, string? 业务员名称, string? 本公司抬头, string? 备注, bool? 审核ok,
    List<FlcgLineDto> Lines);

public record SaveFlcgLineRequest(
    string? 序号, string? 产品编号, string? 产品名称, string? 产品规格,
    double? 数量, string? 数量单位, double? 单价, double? 总金额, string? 质量要求);

public record SaveFlcgRequest(
    string? 订单号, DateTime? 日期, DateTime? 交货日期, string? 送货地点,
    string? 工厂编号, string? 工厂简称, string? 生产单位,
    string? 联系人, string? 联系电话, string? 下单人, string? 审核人,
    string? 部门名称, string? 业务员名称, string? 本公司抬头, string? 备注,
    List<SaveFlcgLineRequest> Lines);

public class FlcgService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;

    public FlcgService(ZtexScaffoldContext db, SequenceService seq)
    {
        _db = db;
        _seq = seq;
    }

    public async Task<PageResult<FlcgListItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.辅料采购s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x => x.采购编号.Contains(search)
                || (x.订单号 != null && x.订单号.Contains(search))
                || (x.工厂简称 != null && x.工厂简称.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(x => x.Id)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new FlcgListItem(x.采购编号, x.订单号, x.日期, x.工厂简称,
                x.部门名称, x.业务员名称, x.交货日期, x.审核ok))
            .ToListAsync();
        return new PageResult<FlcgListItem>(items, total);
    }

    public async Task<FlcgDetailDto?> GetAsync(string no)
    {
        var h = await _db.辅料采购s.FirstOrDefaultAsync(x => x.采购编号 == no);
        if (h == null) return null;
        var lines = await _db.辅料采购明细s.Where(x => x.采购编号 == no).OrderBy(x => x.序号)
            .Select(x => new FlcgLineDto(x.序号, x.产品编号, x.产品名称, x.产品规格,
                x.数量, x.数量单位, x.单价, x.总金额, x.质量要求))
            .ToListAsync();
        return new FlcgDetailDto(h.采购编号, h.订单号, h.日期, h.交货日期,
            h.送货地点, h.工厂编号, h.工厂简称, h.生产单位,
            h.联系人, h.联系电话, h.下单人, h.审核人,
            h.部门名称, h.业务员名称, h.本公司抬头, h.备注, h.审核ok, lines);
    }

    public async Task<string> GetNextNoAsync() =>
        await _seq.GetNextNoAsync("辅料采购", "采购编号", "FLCG");

    public async Task<FlcgDetailDto> CreateAsync(SaveFlcgRequest req)
    {
        var no = await GetNextNoAsync();
        var h = new 辅料采购 { 采购编号 = no };
        CopyHeader(h, req);
        _db.辅料采购s.Add(h);
        AddLines(no, req.Lines);
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<FlcgDetailDto?> UpdateAsync(string no, SaveFlcgRequest req)
    {
        var h = await _db.辅料采购s.FirstOrDefaultAsync(x => x.采购编号 == no);
        if (h == null) return null;
        CopyHeader(h, req);
        var old = await _db.辅料采购明细s.Where(x => x.采购编号 == no).ToListAsync();
        _db.辅料采购明细s.RemoveRange(old);
        AddLines(no, req.Lines);
        await _db.SaveChangesAsync();
        return await GetAsync(no);
    }

    public async Task<bool> DeleteAsync(string no)
    {
        var h = await _db.辅料采购s.FirstOrDefaultAsync(x => x.采购编号 == no);
        if (h == null) return false;
        var lines = await _db.辅料采购明细s.Where(x => x.采购编号 == no).ToListAsync();
        _db.辅料采购明细s.RemoveRange(lines);
        _db.辅料采购s.Remove(h);
        await _db.SaveChangesAsync();
        return true;
    }

    private static void CopyHeader(辅料采购 h, SaveFlcgRequest req)
    {
        h.订单号 = req.订单号;
        h.日期 = req.日期;
        h.交货日期 = req.交货日期;
        h.送货地点 = req.送货地点;
        h.工厂编号 = req.工厂编号;
        h.工厂简称 = req.工厂简称;
        h.生产单位 = req.生产单位;
        h.联系人 = req.联系人;
        h.联系电话 = req.联系电话;
        h.下单人 = req.下单人;
        h.审核人 = req.审核人;
        h.部门名称 = req.部门名称;
        h.业务员名称 = req.业务员名称;
        h.本公司抬头 = req.本公司抬头;
        h.备注 = req.备注;
    }

    private void AddLines(string no, List<SaveFlcgLineRequest> lines)
    {
        for (int i = 0; i < lines.Count; i++)
        {
            var l = lines[i];
            _db.辅料采购明细s.Add(new 辅料采购明细
            {
                采购编号 = no,
                序号 = string.IsNullOrWhiteSpace(l.序号) ? (i + 1).ToString() : l.序号,
                产品编号 = l.产品编号,
                产品名称 = l.产品名称,
                产品规格 = l.产品规格,
                数量 = l.数量,
                数量单位 = l.数量单位,
                单价 = l.单价,
                总金额 = l.总金额,
                质量要求 = l.质量要求,
            });
        }
    }
}
