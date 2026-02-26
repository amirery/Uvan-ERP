using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

// ─── DTOs ────────────────────────────────────────────────────────────────────

public record CgsqListItem(
    string Uuid, DateTime? 申请日期, string? 申请部门, string? 申请人,
    string? 订单号, string? 客户简称, string? 业务员名称,
    string? 签审状态, bool? 完成, bool? 提交);

public record CgsqLineDto(
    int Id, string 序号, string? 产品编号, string? 产品名称,
    string? 产品规格, string? 数量, string? 备注);

public record CgsqDetailDto(
    string Uuid, DateTime? 申请日期, string? 申请部门, string? 申请人,
    string? 采购完成时间, string? 订单号, string? 客户简称,
    string? 业务员名称, string? 部门名称, string? 签审状态,
    bool? 完成, bool? 提交, bool? 经理审核,
    List<CgsqLineDto> Lines);

public record SaveCgsqLineRequest(
    string? 序号, string? 产品编号, string? 产品名称,
    string? 产品规格, string? 数量, string? 备注);

public record SaveCgsqRequest(
    DateTime? 申请日期, string? 申请部门, string? 申请人,
    string? 采购完成时间, string? 订单号, string? 客户简称,
    string? 业务员名称, string? 部门名称,
    List<SaveCgsqLineRequest> Lines);

// ─── Service ─────────────────────────────────────────────────────────────────

public class CgsqService
{
    private readonly ZtexScaffoldContext _db;

    public CgsqService(ZtexScaffoldContext db) => _db = db;

    public async Task<PageResult<CgsqListItem>> GetListAsync(
        int page, int pageSize, string? search, bool? completed)
    {
        var q = _db.采购申请表s.AsNoTracking().AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(c => c.Uuid.Contains(search) ||
                (c.申请人 != null && c.申请人.Contains(search)) ||
                (c.客户简称 != null && c.客户简称.Contains(search)) ||
                (c.订单号 != null && c.订单号.Contains(search)));
        if (completed.HasValue)
            q = q.Where(c => c.完成 == completed.Value);

        var total = await q.CountAsync();
        var items = await q
            .OrderByDescending(c => c.申请日期)
            .ThenByDescending(c => c.Id)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(c => new CgsqListItem(
                c.Uuid, c.申请日期, c.申请部门, c.申请人,
                c.订单号, c.客户简称, c.业务员名称,
                c.签审状态, c.完成, c.提交))
            .ToListAsync();
        return new PageResult<CgsqListItem>(items, total);
    }

    public async Task<CgsqDetailDto?> GetAsync(string uuid)
    {
        var h = await _db.采购申请表s.AsNoTracking()
            .FirstOrDefaultAsync(c => c.Uuid == uuid);
        if (h == null) return null;

        var lines = await _db.采购申请表明细s.AsNoTracking()
            .Where(l => l.Uuid == uuid).OrderBy(l => l.序号)
            .Select(l => new CgsqLineDto(
                l.Id, l.序号, l.产品编号, l.产品名称,
                l.产品规格, l.数量, l.备注))
            .ToListAsync();

        return new CgsqDetailDto(
            h.Uuid, h.申请日期, h.申请部门, h.申请人,
            h.采购完成时间, h.订单号, h.客户简称,
            h.业务员名称, h.部门名称, h.签审状态,
            h.完成, h.提交, h.经理审核, lines);
    }

    public async Task<CgsqDetailDto> CreateAsync(SaveCgsqRequest req)
    {
        var uuid = Guid.NewGuid().ToString();
        var h = MapHeader(uuid, req);
        _db.采购申请表s.Add(h);
        _db.采购申请表明细s.AddRange(MapLines(uuid, req.Lines));
        await _db.SaveChangesAsync();
        return (await GetAsync(uuid))!;
    }

    public async Task<CgsqDetailDto> UpdateAsync(string uuid, SaveCgsqRequest req)
    {
        var h = await _db.采购申请表s.FindAsync(uuid)
            ?? throw new KeyNotFoundException($"采购申请 {uuid} 不存在");
        UpdateHeader(h, req);
        _db.采购申请表明细s.RemoveRange(
            _db.采购申请表明细s.Where(l => l.Uuid == uuid));
        _db.采购申请表明细s.AddRange(MapLines(uuid, req.Lines));
        await _db.SaveChangesAsync();
        return (await GetAsync(uuid))!;
    }

    public async Task DeleteAsync(string uuid)
    {
        var h = await _db.采购申请表s.FindAsync(uuid)
            ?? throw new KeyNotFoundException($"采购申请 {uuid} 不存在");
        _db.采购申请表明细s.RemoveRange(
            _db.采购申请表明细s.Where(l => l.Uuid == uuid));
        _db.采购申请表s.Remove(h);
        await _db.SaveChangesAsync();
    }

    // ── helpers ──────────────────────────────────────────────────────────────

    private static 采购申请表 MapHeader(string uuid, SaveCgsqRequest req) => new()
    {
        Uuid = uuid,
        申请日期 = req.申请日期 ?? DateTime.Today,
        申请部门 = req.申请部门, 申请人 = req.申请人,
        采购完成时间 = req.采购完成时间, 订单号 = req.订单号,
        客户简称 = req.客户简称, 业务员名称 = req.业务员名称,
        部门名称 = req.部门名称,
    };

    private static void UpdateHeader(采购申请表 h, SaveCgsqRequest req)
    {
        h.申请日期 = req.申请日期 ?? h.申请日期;
        h.申请部门 = req.申请部门; h.申请人 = req.申请人;
        h.采购完成时间 = req.采购完成时间; h.订单号 = req.订单号;
        h.客户简称 = req.客户简称; h.业务员名称 = req.业务员名称;
        h.部门名称 = req.部门名称;
    }

    private static List<采购申请表明细> MapLines(string uuid, List<SaveCgsqLineRequest> src)
        => src.Select((l, i) => new 采购申请表明细
        {
            Uuid = uuid,
            序号 = l.序号 ?? (i + 1).ToString(),
            产品编号 = l.产品编号, 产品名称 = l.产品名称,
            产品规格 = l.产品规格, 数量 = l.数量, 备注 = l.备注,
        }).ToList();
}
