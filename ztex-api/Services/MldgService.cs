using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record MldgListItem(
    string 合同号, string? 订单号, DateTime? 日期, string? 供方简称,
    string? 需方简称, string? 部门名称, string? 业务员名称,
    string? 交货时间, bool? 审核ok);

public record MldgLineDto(
    string 序号, string? 名称, string? 花型编号, string? 门幅,
    string? 规格, double? 数量, string? 数量单位, double? 单价, string? 要求);

public record MldgDetailDto(
    string 合同号, string? 订单号, DateTime? 日期, string? 交货时间, string? 备注,
    string? 供方编号, string? 供方简称, string? 供方名称, string? 供方联系人,
    string? 需方简称, string? 需方联系人,
    string? 部门名称, string? 业务员名称, bool? 审核ok,
    List<MldgLineDto> Lines);

public record SaveMldgLineRequest(
    string? 序号, string? 名称, string? 花型编号, string? 门幅,
    string? 规格, double? 数量, string? 数量单位, double? 单价, string? 要求);

public record SaveMldgRequest(
    string? 订单号, DateTime? 日期, string? 交货时间, string? 备注,
    string? 供方编号, string? 供方简称, string? 供方名称, string? 供方联系人,
    string? 需方简称, string? 需方联系人,
    string? 部门名称, string? 业务员名称,
    List<SaveMldgLineRequest> Lines);

public class MldgService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;

    public MldgService(ZtexScaffoldContext db, SequenceService seq)
    {
        _db = db;
        _seq = seq;
    }

    public async Task<PageResult<MldgListItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.面料订购合同s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x => x.合同号.Contains(search)
                || (x.订单号 != null && x.订单号.Contains(search))
                || (x.供方简称 != null && x.供方简称.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(x => x.Id)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new MldgListItem(x.合同号, x.订单号, x.日期, x.供方简称,
                x.需方简称, x.部门名称, x.业务员名称, x.交货时间, x.审核ok))
            .ToListAsync();
        return new PageResult<MldgListItem>(items, total);
    }

    public async Task<MldgDetailDto?> GetAsync(string no)
    {
        var h = await _db.面料订购合同s.FirstOrDefaultAsync(x => x.合同号 == no);
        if (h == null) return null;
        var lines = await _db.面料订购合同明细s.Where(x => x.合同号 == no).OrderBy(x => x.序号)
            .Select(x => new MldgLineDto(x.序号, x.名称, x.花型编号, x.门幅,
                x.规格, x.数量, x.数量单位, x.单价, x.要求))
            .ToListAsync();
        return new MldgDetailDto(h.合同号, h.订单号, h.日期, h.交货时间, h.备注,
            h.供方编号, h.供方简称, h.供方名称, h.供方联系人,
            h.需方简称, h.需方联系人,
            h.部门名称, h.业务员名称, h.审核ok, lines);
    }

    public async Task<string> GetNextNoAsync() =>
        await _seq.GetNextNoAsync("面料订购合同", "合同号", "MLCG");

    public async Task<MldgDetailDto> CreateAsync(SaveMldgRequest req)
    {
        var no = await GetNextNoAsync();
        var h = new 面料订购合同 { 合同号 = no };
        CopyHeader(h, req);
        _db.面料订购合同s.Add(h);
        AddLines(no, req.Lines);
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<MldgDetailDto?> UpdateAsync(string no, SaveMldgRequest req)
    {
        var h = await _db.面料订购合同s.FirstOrDefaultAsync(x => x.合同号 == no);
        if (h == null) return null;
        CopyHeader(h, req);
        var old = await _db.面料订购合同明细s.Where(x => x.合同号 == no).ToListAsync();
        _db.面料订购合同明细s.RemoveRange(old);
        AddLines(no, req.Lines);
        await _db.SaveChangesAsync();
        return await GetAsync(no);
    }

    public async Task<bool> DeleteAsync(string no)
    {
        var h = await _db.面料订购合同s.FirstOrDefaultAsync(x => x.合同号 == no);
        if (h == null) return false;
        var lines = await _db.面料订购合同明细s.Where(x => x.合同号 == no).ToListAsync();
        _db.面料订购合同明细s.RemoveRange(lines);
        _db.面料订购合同s.Remove(h);
        await _db.SaveChangesAsync();
        return true;
    }

    private static void CopyHeader(面料订购合同 h, SaveMldgRequest req)
    {
        h.订单号 = req.订单号;
        h.日期 = req.日期;
        h.交货时间 = req.交货时间;
        h.备注 = req.备注;
        h.供方编号 = req.供方编号;
        h.供方简称 = req.供方简称;
        h.供方名称 = req.供方名称;
        h.供方联系人 = req.供方联系人;
        h.需方简称 = req.需方简称;
        h.需方联系人 = req.需方联系人;
        h.部门名称 = req.部门名称;
        h.业务员名称 = req.业务员名称;
    }

    private void AddLines(string no, List<SaveMldgLineRequest> lines)
    {
        for (int i = 0; i < lines.Count; i++)
        {
            var l = lines[i];
            _db.面料订购合同明细s.Add(new 面料订购合同明细
            {
                合同号 = no,
                序号 = string.IsNullOrWhiteSpace(l.序号) ? (i + 1).ToString() : l.序号,
                名称 = l.名称,
                花型编号 = l.花型编号,
                门幅 = l.门幅,
                规格 = l.规格,
                数量 = l.数量,
                数量单位 = l.数量单位,
                单价 = l.单价,
                要求 = l.要求,
            });
        }
    }
}
