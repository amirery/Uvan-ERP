using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record WfjgdListItem(string 加工单号, DateTime? 交货日期, string? 订单号, string? 加工单位简称, string? 外发负责人, string? 业务员名称, string? 签审状态, bool? 完成);
public record WfjgdLineDto(int Id, string? 序号, string? 产品编号, string? 产品名称, string? 产品规格, double? 数量, double? 加工单价, string? 计量单位, string? 加工内容, string? 备注);
public record WfjgdDetailDto(string 加工单号, DateTime? 交货日期, DateTime? 领货日期, string? 订单号, string? 加工单位编号, string? 加工单位简称, string? 加工单位, string? 外发负责人, string? 备注, string? 部门名称, string? 业务员名称, bool? 提交, string? 签审状态, bool? 完成, List<WfjgdLineDto> Lines);
public record SaveWfjgdLineRequest(string? 序号, string? 产品编号, string? 产品名称, string? 产品规格, double? 数量, double? 加工单价, string? 计量单位, string? 加工内容, string? 做工要求, string? 备注);
public record SaveWfjgdRequest(DateTime? 交货日期, DateTime? 领货日期, string? 订单号, string? 加工单位编号, string? 加工单位简称, string? 加工单位, string? 外发负责人, string? 备注, string? 部门名称, string? 业务员名称, List<SaveWfjgdLineRequest> Lines);

public class WfjgdService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;
    public WfjgdService(ZtexScaffoldContext db, SequenceService seq) { _db = db; _seq = seq; }

    public async Task<PageResult<WfjgdListItem>> GetListAsync(int page, int pageSize, string? search, bool? completed)
    {
        var q = _db.外发加工单s.AsNoTracking().AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(c => c.加工单号.Contains(search) || (c.订单号 != null && c.订单号.Contains(search)) || (c.加工单位简称 != null && c.加工单位简称.Contains(search)));
        if (completed.HasValue) q = q.Where(c => c.完成 == completed.Value);
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(c => c.加工单号).Skip((page - 1) * pageSize).Take(pageSize)
            .Select(c => new WfjgdListItem(c.加工单号, c.交货日期, c.订单号, c.加工单位简称, c.外发负责人, c.业务员名称, c.签审状态, c.完成))
            .ToListAsync();
        return new PageResult<WfjgdListItem>(items, total);
    }

    public async Task<WfjgdDetailDto?> GetAsync(string no)
    {
        var h = await _db.外发加工单s.AsNoTracking().FirstOrDefaultAsync(c => c.加工单号 == no);
        if (h == null) return null;
        var lines = await _db.外发加工单明细s.AsNoTracking().Where(l => l.加工单号 == no).OrderBy(l => l.序号)
            .Select(l => new WfjgdLineDto(l.Id, l.序号, l.产品编号, l.产品名称, l.产品规格, l.数量, l.加工单价, l.计量单位, l.加工内容, l.备注))
            .ToListAsync();
        return new WfjgdDetailDto(h.加工单号, h.交货日期, h.领货日期, h.订单号, h.加工单位编号, h.加工单位简称, h.加工单位, h.外发负责人, h.备注, h.部门名称, h.业务员名称, h.提交, h.签审状态, h.完成, lines);
    }

    public async Task<string> GetNextNoAsync() => await _seq.GetNextNoAsync("外发加工单", "加工单号", "WFJG");

    public async Task<WfjgdDetailDto> CreateAsync(SaveWfjgdRequest req)
    {
        var no = await GetNextNoAsync();
        _db.外发加工单s.Add(new 外发加工单
        {
            加工单号 = no, 交货日期 = req.交货日期, 领货日期 = req.领货日期, 订单号 = req.订单号,
            加工单位编号 = req.加工单位编号, 加工单位简称 = req.加工单位简称, 加工单位 = req.加工单位,
            外发负责人 = req.外发负责人, 备注 = req.备注, 部门名称 = req.部门名称, 业务员名称 = req.业务员名称,
        });
        AddLines(no, req.Lines);
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<WfjgdDetailDto> UpdateAsync(string no, SaveWfjgdRequest req)
    {
        var h = await _db.外发加工单s.FindAsync(no) ?? throw new KeyNotFoundException($"加工单号 {no} 不存在");
        h.交货日期 = req.交货日期; h.领货日期 = req.领货日期; h.订单号 = req.订单号;
        h.加工单位编号 = req.加工单位编号; h.加工单位简称 = req.加工单位简称; h.加工单位 = req.加工单位;
        h.外发负责人 = req.外发负责人; h.备注 = req.备注; h.部门名称 = req.部门名称; h.业务员名称 = req.业务员名称;
        var old = await _db.外发加工单明细s.Where(l => l.加工单号 == no).ToListAsync();
        _db.外发加工单明细s.RemoveRange(old);
        AddLines(no, req.Lines);
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task DeleteAsync(string no)
    {
        var h = await _db.外发加工单s.FindAsync(no) ?? throw new KeyNotFoundException($"加工单号 {no} 不存在");
        var lines = await _db.外发加工单明细s.Where(l => l.加工单号 == no).ToListAsync();
        _db.外发加工单明细s.RemoveRange(lines);
        _db.外发加工单s.Remove(h);
        await _db.SaveChangesAsync();
    }

    private void AddLines(string no, List<SaveWfjgdLineRequest> lines)
    {
        for (int i = 0; i < lines.Count; i++)
        {
            var l = lines[i];
            _db.外发加工单明细s.Add(new 外发加工单明细
            {
                加工单号 = no,
                序号 = string.IsNullOrWhiteSpace(l.序号) ? (i + 1).ToString() : l.序号,
                产品编号 = l.产品编号,
                产品名称 = l.产品名称,
                产品规格 = l.产品规格,
                数量 = l.数量,
                加工单价 = l.加工单价,
                计量单位 = l.计量单位,
                加工内容 = l.加工内容,
                做工要求 = l.做工要求,
                备注 = l.备注,
            });
        }
    }
}
