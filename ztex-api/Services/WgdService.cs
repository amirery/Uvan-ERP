using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record WgdListItem(
    string 完工单号, DateTime? 日期, string? 业务员名称, string? 部门名称,
    bool? 审批ok, bool? 完成);

public record WgdLineDto(
    string 序号, string? 工序, string? 订单号, string? 产品名称,
    string? 产品规格, string? 花型中文名称, string? 完工部门, string? 完工人员,
    double? 完工数量, string? 数量单位, double? 工价, double? 金额, string? 备注);

public record WgdDetailDto(
    string 完工单号, DateTime? 日期, string? 业务员名称, string? 部门名称,
    bool? 审批ok, bool? 完成,
    List<WgdLineDto> Lines);

public record SaveWgdLineRequest(
    string? 序号, string? 工序, string? 订单号, string? 产品名称,
    string? 产品规格, string? 花型中文名称, string? 完工部门, string? 完工人员,
    double? 完工数量, string? 数量单位, double? 工价, double? 金额, string? 备注);

public record SaveWgdRequest(
    DateTime? 日期, string? 业务员名称, string? 部门名称,
    List<SaveWgdLineRequest> Lines);

public class WgdService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;

    public WgdService(ZtexScaffoldContext db, SequenceService seq)
    {
        _db = db;
        _seq = seq;
    }

    public async Task<PageResult<WgdListItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.完工单s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x => x.完工单号.Contains(search) || (x.业务员名称 != null && x.业务员名称.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(x => x.Id)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new WgdListItem(x.完工单号, x.日期, x.业务员名称, x.部门名称, x.审批ok, x.完成))
            .ToListAsync();
        return new PageResult<WgdListItem>(items, total);
    }

    public async Task<WgdDetailDto?> GetAsync(string no)
    {
        var h = await _db.完工单s.FirstOrDefaultAsync(x => x.完工单号 == no);
        if (h == null) return null;
        var lines = await _db.完工单明细s.Where(x => x.完工单号 == no).OrderBy(x => x.序号)
            .Select(x => new WgdLineDto(x.序号, x.工序, x.订单号, x.产品名称, x.产品规格, x.花型中文名称, x.完工部门, x.完工人员, x.完工数量, x.数量单位, x.工价, x.金额, null))
            .ToListAsync();
        return new WgdDetailDto(h.完工单号, h.日期, h.业务员名称, h.部门名称, h.审批ok, h.完成, lines);
    }

    public async Task<string> GetNextNoAsync() =>
        await _seq.GetNextNoAsync("完工单", "完工单号", "WGD");

    public async Task<WgdDetailDto> CreateAsync(SaveWgdRequest req)
    {
        var no = await GetNextNoAsync();
        _db.完工单s.Add(new 完工单 { 完工单号 = no, 日期 = req.日期, 业务员名称 = req.业务员名称, 部门名称 = req.部门名称 });
        AddLines(no, req.Lines);
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<WgdDetailDto?> UpdateAsync(string no, SaveWgdRequest req)
    {
        var h = await _db.完工单s.FirstOrDefaultAsync(x => x.完工单号 == no);
        if (h == null) return null;
        h.日期 = req.日期;
        h.业务员名称 = req.业务员名称;
        h.部门名称 = req.部门名称;
        var old = await _db.完工单明细s.Where(x => x.完工单号 == no).ToListAsync();
        _db.完工单明细s.RemoveRange(old);
        AddLines(no, req.Lines);
        await _db.SaveChangesAsync();
        return await GetAsync(no);
    }

    public async Task<bool> DeleteAsync(string no)
    {
        var h = await _db.完工单s.FirstOrDefaultAsync(x => x.完工单号 == no);
        if (h == null) return false;
        var lines = await _db.完工单明细s.Where(x => x.完工单号 == no).ToListAsync();
        _db.完工单明细s.RemoveRange(lines);
        _db.完工单s.Remove(h);
        await _db.SaveChangesAsync();
        return true;
    }

    private void AddLines(string no, List<SaveWgdLineRequest> lines)
    {
        for (int i = 0; i < lines.Count; i++)
        {
            var l = lines[i];
            _db.完工单明细s.Add(new 完工单明细
            {
                完工单号 = no,
                序号 = string.IsNullOrWhiteSpace(l.序号) ? (i + 1).ToString() : l.序号,
                工序 = l.工序,
                订单号 = l.订单号,
                产品名称 = l.产品名称,
                产品规格 = l.产品规格,
                花型中文名称 = l.花型中文名称,
                完工部门 = l.完工部门,
                完工人员 = l.完工人员,
                完工数量 = l.完工数量,
                数量单位 = l.数量单位,
                工价 = l.工价,
                金额 = l.金额,
            });
        }
    }
}
