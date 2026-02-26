using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record QcListItem(string Uuid, DateTime? 日期, string? 检验员, string? 订单号,
    string? 半成品, string? 部门名称, string? 业务员名称, string? 签审状态);

public record QcLineDto(string 序号, string? 检验日期, string? 订单号, string? 工序,
    string? 产品名称, string? 产品尺寸, double? 订单数量, double? 抽检数, double? 次品数,
    string? 问题点, string? 备注);

public record QcDetailDto(string Uuid, DateTime? 日期, string? 检验员, string? 订单号,
    string? 半成品, string? 部门名称, string? 业务员名称, string? 签审状态,
    List<QcLineDto> lines);

public record SaveQcLineRequest
{
    public string? 序号 { get; init; }
    public string? 检验日期 { get; init; }
    public string? 订单号 { get; init; }
    public string? 工序 { get; init; }
    public string? 产品名称 { get; init; }
    public string? 产品尺寸 { get; init; }
    public double? 订单数量 { get; init; }
    public double? 抽检数 { get; init; }
    public double? 次品数 { get; init; }
    public string? 问题点 { get; init; }
    public string? 备注 { get; init; }
}

public record SaveQcRequest
{
    public DateTime? 日期 { get; init; }
    public string? 检验员 { get; init; }
    public string? 订单号 { get; init; }
    public string? 半成品 { get; init; }
    public string? 部门名称 { get; init; }
    public string? 业务员名称 { get; init; }
    public List<SaveQcLineRequest> Lines { get; init; } = new();
}

public class QcService
{
    private readonly ZtexScaffoldContext _db;

    public QcService(ZtexScaffoldContext db) => _db = db;

    public async Task<PageResult<QcListItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.半成品检验报告s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(e => (e.订单号 != null && e.订单号.Contains(search))
                || (e.检验员 != null && e.检验员.Contains(search))
                || (e.半成品 != null && e.半成品.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(e => e.Id)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(e => new QcListItem(e.Uuid, e.日期, e.检验员, e.订单号,
                e.半成品, e.部门名称, e.业务员名称, e.签审状态))
            .ToListAsync();
        return new PageResult<QcListItem>(items, total);
    }

    public async Task<QcDetailDto?> GetAsync(string uuid)
    {
        var h = await _db.半成品检验报告s.FindAsync(uuid);
        if (h == null) return null;
        var lines = await _db.半成品检验报告明细s.Where(e => e.Uuid == uuid)
            .OrderBy(e => e.序号)
            .Select(e => new QcLineDto(e.序号, e.检验日期, e.订单号, e.工序,
                e.产品名称, e.产品尺寸, e.订单数量, e.抽检数, e.次品数, e.问题点, e.备注))
            .ToListAsync();
        return new QcDetailDto(h.Uuid, h.日期, h.检验员, h.订单号,
            h.半成品, h.部门名称, h.业务员名称, h.签审状态, lines);
    }

    public async Task<string> CreateAsync(SaveQcRequest req)
    {
        var uuid = Guid.NewGuid().ToString();
        _db.半成品检验报告s.Add(new 半成品检验报告
        {
            Uuid = uuid,
            日期 = req.日期,
            检验员 = req.检验员,
            订单号 = req.订单号,
            半成品 = req.半成品,
            部门名称 = req.部门名称,
            业务员名称 = req.业务员名称,
        });
        foreach (var l in req.Lines)
            _db.半成品检验报告明细s.Add(MapLine(uuid, l));
        await _db.SaveChangesAsync();
        return uuid;
    }

    public async Task UpdateAsync(string uuid, SaveQcRequest req)
    {
        var h = await _db.半成品检验报告s.FindAsync(uuid) ?? throw new KeyNotFoundException();
        h.日期 = req.日期;
        h.检验员 = req.检验员;
        h.订单号 = req.订单号;
        h.半成品 = req.半成品;
        h.部门名称 = req.部门名称;
        h.业务员名称 = req.业务员名称;
        _db.半成品检验报告明细s.RemoveRange(_db.半成品检验报告明细s.Where(e => e.Uuid == uuid));
        foreach (var l in req.Lines)
            _db.半成品检验报告明细s.Add(MapLine(uuid, l));
        await _db.SaveChangesAsync();
    }

    public async Task DeleteAsync(string uuid)
    {
        var h = await _db.半成品检验报告s.FindAsync(uuid) ?? throw new KeyNotFoundException();
        _db.半成品检验报告明细s.RemoveRange(_db.半成品检验报告明细s.Where(e => e.Uuid == uuid));
        _db.半成品检验报告s.Remove(h);
        await _db.SaveChangesAsync();
    }

    private static 半成品检验报告明细 MapLine(string uuid, SaveQcLineRequest l) => new()
    {
        Uuid = uuid,
        序号 = l.序号 ?? "",
        检验日期 = l.检验日期,
        订单号 = l.订单号,
        工序 = l.工序,
        产品名称 = l.产品名称,
        产品尺寸 = l.产品尺寸,
        订单数量 = l.订单数量,
        抽检数 = l.抽检数,
        次品数 = l.次品数,
        问题点 = l.问题点,
        备注 = l.备注,
    };
}
