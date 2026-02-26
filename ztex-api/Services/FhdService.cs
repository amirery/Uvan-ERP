using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record FhdListItem(int Id, string? 发货单号, DateTime? 日期, string? 客户简称,
    double? 出货箱数, DateTime? 出货日期, string? 业务员, string? 部门名称, string? 签审状态);

public record FhdLineDto(string 序号, string? 订单号, string? 产品条码, string? 花型中文名称,
    string? 产品规格, double? 装箱数量, string? 箱号, double? 箱数, double? 数量,
    double? 单价, double? 金额, string? 备注);

public record FhdDetailDto(int Id, string? 发货单号, DateTime? 日期, string? 客户简称,
    string? 客户名称, string? 收货地址, string? 品牌, string? 业务员, double? 出货箱数,
    DateTime? 出货日期, string? 商品描述, string? 部门名称, string? 制单员名称, string? 备注,
    string? 签审状态, List<FhdLineDto> lines);

public record SaveFhdLineRequest
{
    public string? 序号 { get; init; }
    public string? 订单号 { get; init; }
    public string? 产品条码 { get; init; }
    public string? 花型中文名称 { get; init; }
    public string? 产品规格 { get; init; }
    public double? 装箱数量 { get; init; }
    public string? 箱号 { get; init; }
    public double? 箱数 { get; init; }
    public double? 数量 { get; init; }
    public double? 单价 { get; init; }
    public double? 金额 { get; init; }
    public string? 备注 { get; init; }
}

public record SaveFhdRequest
{
    public DateTime? 日期 { get; init; }
    public string? 客户简称 { get; init; }
    public string? 客户名称 { get; init; }
    public string? 收货地址 { get; init; }
    public string? 品牌 { get; init; }
    public string? 业务员 { get; init; }
    public double? 出货箱数 { get; init; }
    public DateTime? 出货日期 { get; init; }
    public string? 商品描述 { get; init; }
    public string? 部门名称 { get; init; }
    public string? 制单员名称 { get; init; }
    public string? 备注 { get; init; }
    public List<SaveFhdLineRequest> Lines { get; init; } = new();
}

public class FhdService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;

    public FhdService(ZtexScaffoldContext db, SequenceService seq)
    {
        _db = db;
        _seq = seq;
    }

    public async Task<PageResult<FhdListItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.发货单s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(e => (e.发货单号 != null && e.发货单号.Contains(search))
                || (e.客户简称 != null && e.客户简称.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(e => e.Id)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(e => new FhdListItem(e.Id, e.发货单号, e.日期, e.客户简称,
                e.出货箱数, e.出货日期, e.业务员, e.部门名称, e.签审状态))
            .ToListAsync();
        return new PageResult<FhdListItem>(items, total);
    }

    public async Task<FhdDetailDto?> GetAsync(int id)
    {
        var h = await _db.发货单s.FindAsync(id);
        if (h == null) return null;
        var lines = await _db.发货单明细s
            .Where(e => e.发货单号 == h.发货单号)
            .OrderBy(e => e.序号)
            .Select(e => new FhdLineDto(e.序号, e.订单号, e.产品条码, e.花型中文名称,
                e.产品规格, e.装箱数量, e.箱号, e.箱数, e.数量, e.单价, e.金额, e.备注))
            .ToListAsync();
        return new FhdDetailDto(h.Id, h.发货单号, h.日期, h.客户简称,
            h.客户名称, h.收货地址, h.品牌, h.业务员, h.出货箱数,
            h.出货日期, h.商品描述, h.部门名称, h.制单员名称, h.备注, h.签审状态, lines);
    }

    public Task<string> NextNoAsync() => _seq.GetNextNoAsync("发货单", "发货单号", "FHD");

    public async Task<int> CreateAsync(SaveFhdRequest req)
    {
        var no = await NextNoAsync();
        var h = new 发货单
        {
            发货单号 = no,
            日期 = req.日期,
            客户简称 = req.客户简称,
            客户名称 = req.客户名称,
            收货地址 = req.收货地址,
            品牌 = req.品牌,
            业务员 = req.业务员,
            出货箱数 = req.出货箱数,
            出货日期 = req.出货日期,
            商品描述 = req.商品描述,
            部门名称 = req.部门名称,
            制单员名称 = req.制单员名称,
            备注 = req.备注,
        };
        _db.发货单s.Add(h);
        await _db.SaveChangesAsync();
        foreach (var l in req.Lines)
            _db.发货单明细s.Add(MapLine(no, l));
        await _db.SaveChangesAsync();
        return h.Id;
    }

    public async Task UpdateAsync(int id, SaveFhdRequest req)
    {
        var h = await _db.发货单s.FindAsync(id) ?? throw new KeyNotFoundException();
        h.日期 = req.日期;
        h.客户简称 = req.客户简称;
        h.客户名称 = req.客户名称;
        h.收货地址 = req.收货地址;
        h.品牌 = req.品牌;
        h.业务员 = req.业务员;
        h.出货箱数 = req.出货箱数;
        h.出货日期 = req.出货日期;
        h.商品描述 = req.商品描述;
        h.部门名称 = req.部门名称;
        h.制单员名称 = req.制单员名称;
        h.备注 = req.备注;
        if (h.发货单号 != null)
        {
            _db.发货单明细s.RemoveRange(_db.发货单明细s.Where(e => e.发货单号 == h.发货单号));
            foreach (var l in req.Lines)
                _db.发货单明细s.Add(MapLine(h.发货单号, l));
        }
        await _db.SaveChangesAsync();
    }

    public async Task DeleteAsync(int id)
    {
        var h = await _db.发货单s.FindAsync(id) ?? throw new KeyNotFoundException();
        if (h.发货单号 != null)
            _db.发货单明细s.RemoveRange(_db.发货单明细s.Where(e => e.发货单号 == h.发货单号));
        _db.发货单s.Remove(h);
        await _db.SaveChangesAsync();
    }

    private static 发货单明细 MapLine(string no, SaveFhdLineRequest l) => new()
    {
        发货单号 = no,
        序号 = l.序号 ?? "",
        订单号 = l.订单号,
        产品条码 = l.产品条码,
        花型中文名称 = l.花型中文名称,
        产品规格 = l.产品规格,
        装箱数量 = l.装箱数量,
        箱号 = l.箱号,
        箱数 = l.箱数,
        数量 = l.数量,
        单价 = l.单价,
        金额 = l.金额,
        备注 = l.备注,
    };
}
