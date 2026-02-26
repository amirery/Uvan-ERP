using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record CkListItem(
    string 出库单号, DateTime? 日期, string? 仓库, string? 仓库名称,
    string? 产品类型, string? 工厂简称, string? 订单号, string? 业务员名称,
    bool? 审核ok, string? 签审状态, bool? 完成);

public record CkLineDto(
    string 序号, string? 产品编号, string? 产品名称, string? 产品规格,
    string? 颜色, double? 数量, double? 次品数量, string? 数量单位,
    double? 匹数, double? 箱数, double? 码尺, double? 含税单价, double? 含税金额,
    string? 工厂简称, string? 订单号, string? 工序, string? 备注);

public record CkDetailDto(
    string 出库单号, DateTime? 日期, string? 仓库, string? 仓库名称,
    string? 产品类型, string? 工厂简称, string? 订单号, DateTime? 出货日期,
    string? 品名简述, string? 业务员名称, string? 部门名称, string? 入库单号,
    bool? 审核ok, string? 签审状态, bool? 完成,
    List<CkLineDto> Lines);

public record SaveCkLineRequest(
    string? 序号, string? 产品编号, string? 产品名称, string? 产品规格,
    string? 颜色, double? 数量, double? 次品数量, string? 数量单位,
    double? 匹数, double? 箱数, double? 码尺, double? 含税单价, double? 含税金额,
    string? 工厂简称, string? 订单号, string? 工序, string? 备注);

public record SaveCkRequest(
    DateTime? 日期, string? 仓库, string? 仓库名称, string? 产品类型,
    string? 工厂简称, string? 订单号, DateTime? 出货日期, string? 品名简述,
    string? 业务员名称, string? 部门名称, string? 入库单号,
    List<SaveCkLineRequest> Lines);

public class CkService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;

    public CkService(ZtexScaffoldContext db, SequenceService seq)
    {
        _db = db;
        _seq = seq;
    }

    public async Task<PageResult<CkListItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.出库单s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x => x.出库单号.Contains(search) || (x.订单号 != null && x.订单号.Contains(search)) || (x.工厂简称 != null && x.工厂简称.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(x => x.Id)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new CkListItem(x.出库单号, x.日期, x.仓库, x.仓库名称, x.产品类型, x.工厂简称, x.订单号, x.业务员名称, x.审核ok, x.签审状态, x.完成))
            .ToListAsync();
        return new PageResult<CkListItem>(items, total);
    }

    public async Task<CkDetailDto?> GetAsync(string no)
    {
        var h = await _db.出库单s.FirstOrDefaultAsync(x => x.出库单号 == no);
        if (h == null) return null;
        var lines = await _db.出库单明细s.Where(x => x.出库单号 == no).OrderBy(x => x.序号)
            .Select(x => new CkLineDto(x.序号, x.产品编号, x.产品名称, x.产品规格, x.颜色, x.数量, x.次品数量, x.数量单位, x.匹数, x.箱数, x.码尺, x.含税单价, x.含税金额, x.工厂简称, x.订单号, x.工序, x.备注))
            .ToListAsync();
        return new CkDetailDto(h.出库单号, h.日期, h.仓库, h.仓库名称, h.产品类型, h.工厂简称, h.订单号, h.出货日期, h.品名简述, h.业务员名称, h.部门名称, h.入库单号, h.审核ok, h.签审状态, h.完成, lines);
    }

    public async Task<string> GetNextNoAsync() =>
        await _seq.GetNextNoAsync("出库单", "出库单号", "CKD");

    public async Task<CkDetailDto> CreateAsync(SaveCkRequest req)
    {
        var no = await GetNextNoAsync();
        var h = new 出库单
        {
            出库单号 = no,
            日期 = req.日期,
            仓库 = req.仓库,
            仓库名称 = req.仓库名称,
            产品类型 = req.产品类型,
            工厂简称 = req.工厂简称,
            订单号 = req.订单号,
            出货日期 = req.出货日期,
            品名简述 = req.品名简述,
            业务员名称 = req.业务员名称,
            部门名称 = req.部门名称,
            入库单号 = req.入库单号,
        };
        _db.出库单s.Add(h);
        AddLines(no, req.Lines);
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<CkDetailDto?> UpdateAsync(string no, SaveCkRequest req)
    {
        var h = await _db.出库单s.FirstOrDefaultAsync(x => x.出库单号 == no);
        if (h == null) return null;
        h.日期 = req.日期;
        h.仓库 = req.仓库;
        h.仓库名称 = req.仓库名称;
        h.产品类型 = req.产品类型;
        h.工厂简称 = req.工厂简称;
        h.订单号 = req.订单号;
        h.出货日期 = req.出货日期;
        h.品名简述 = req.品名简述;
        h.业务员名称 = req.业务员名称;
        h.部门名称 = req.部门名称;
        h.入库单号 = req.入库单号;

        var old = await _db.出库单明细s.Where(x => x.出库单号 == no).ToListAsync();
        _db.出库单明细s.RemoveRange(old);
        AddLines(no, req.Lines);
        await _db.SaveChangesAsync();
        return await GetAsync(no);
    }

    public async Task<bool> DeleteAsync(string no)
    {
        var h = await _db.出库单s.FirstOrDefaultAsync(x => x.出库单号 == no);
        if (h == null) return false;
        var lines = await _db.出库单明细s.Where(x => x.出库单号 == no).ToListAsync();
        _db.出库单明细s.RemoveRange(lines);
        _db.出库单s.Remove(h);
        await _db.SaveChangesAsync();
        return true;
    }

    private void AddLines(string no, List<SaveCkLineRequest> lines)
    {
        for (int i = 0; i < lines.Count; i++)
        {
            var l = lines[i];
            _db.出库单明细s.Add(new 出库单明细
            {
                出库单号 = no,
                序号 = string.IsNullOrWhiteSpace(l.序号) ? (i + 1).ToString() : l.序号,
                产品编号 = l.产品编号,
                产品名称 = l.产品名称,
                产品规格 = l.产品规格,
                颜色 = l.颜色,
                数量 = l.数量,
                次品数量 = l.次品数量,
                数量单位 = l.数量单位,
                匹数 = l.匹数,
                箱数 = l.箱数,
                码尺 = l.码尺,
                含税单价 = l.含税单价,
                含税金额 = l.含税金额,
                工厂简称 = l.工厂简称,
                订单号 = l.订单号,
                工序 = l.工序,
                备注 = l.备注,
            });
        }
    }
}
