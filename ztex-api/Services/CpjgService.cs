using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record CpjgListItem(
    string 合同号, DateTime? 日期, string? 订单号, string? 供方简称,
    string? 品名简述, double? 总数量, double? 总金额,
    DateTime? 交货日期, string? 部门名称, string? 业务员名称,
    string? 审批状态, bool? 审批ok);

public record CpjgLineDto(
    string 序号, string? 产品编号, string? 产品名称, string? 产品规格,
    string? 颜色, string? 花型编号, string? 外型尺寸, string? 门幅, string? 克重,
    double? 数量, string? 数量单位, string? 计价方式,
    double? 含税单价, double? 含税金额,
    double? 坯布需用量, double? 坯布数量, double? 入库数量,
    string? 交货时间, string? 工序, string? 加工类型, string? 备注);

public record CpjgDetailDto(
    string 合同号, DateTime? 日期, string? 订单号, DateTime? 交货日期,
    string? 品名简述, string? 签订地址, string? 合同条款,
    string? 供方编号, string? 供方简称, string? 供方名称, string? 供方代表人, string? 供方电话,
    string? 需方简称, string? 需方名称, string? 需方代表人,
    string? 部门名称, string? 业务员名称, string? 制单员名称,
    double? 合计数量, double? 合计金额, double? 损耗率,
    string? 签审状态, bool? 审批ok, string? 备注,
    List<CpjgLineDto> Lines);

public record SaveCpjgLineRequest(
    string? 序号, string? 产品编号, string? 产品名称, string? 产品规格,
    string? 颜色, string? 花型编号, string? 外型尺寸, string? 门幅, string? 克重,
    double? 数量, string? 数量单位, string? 计价方式,
    double? 含税单价, double? 含税金额,
    double? 坯布需用量, double? 坯布数量, double? 入库数量,
    string? 交货时间, string? 工序, string? 加工类型, string? 备注);

public record SaveCpjgRequest(
    string? 订单号, DateTime? 日期, DateTime? 交货日期,
    string? 品名简述, string? 签订地址, string? 合同条款,
    string? 供方编号, string? 供方简称, string? 供方名称, string? 供方代表人, string? 供方电话,
    string? 需方简称, string? 需方名称, string? 需方代表人,
    string? 部门名称, string? 业务员名称, string? 制单员名称,
    double? 合计数量, double? 合计金额, double? 损耗率, string? 备注,
    List<SaveCpjgLineRequest> Lines);

public class CpjgService
{
    private const string 合同类型值 = "成品加工";
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;

    public CpjgService(ZtexScaffoldContext db, SequenceService seq)
    {
        _db = db;
        _seq = seq;
    }

    public async Task<PageResult<CpjgListItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.采购加工合同views.Where(x => x.合同类型 == 合同类型值);
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x => x.合同号.Contains(search)
                || (x.订单号 != null && x.订单号.Contains(search))
                || (x.供方简称 != null && x.供方简称.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(x => x.Id)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new CpjgListItem(x.合同号, x.日期, x.订单号, x.供方简称,
                x.品名简述, x.总数量, x.总金额, x.交货日期,
                x.部门名称, x.业务员名称, x.审批状态, x.审批ok))
            .ToListAsync();
        return new PageResult<CpjgListItem>(items, total);
    }

    public async Task<CpjgDetailDto?> GetAsync(string no)
    {
        var h = await _db.采购加工合同s.FirstOrDefaultAsync(x => x.合同号 == no);
        if (h == null) return null;
        var lines = await _db.采购加工合同明细s.Where(x => x.合同号 == no).OrderBy(x => x.序号)
            .Select(x => new CpjgLineDto(x.序号, x.产品编号, x.产品名称, x.产品规格,
                x.颜色, x.花型编号, x.外型尺寸, x.门幅, x.克重,
                x.数量, x.数量单位, x.计价方式,
                x.含税单价, x.含税金额,
                x.坯布需用量, x.坯布数量, x.入库数量,
                x.交货时间, x.工序, x.加工类型, x.备注))
            .ToListAsync();
        return new CpjgDetailDto(h.合同号, h.日期, h.订单号, h.交货日期,
            h.品名简述, h.签订地址, h.合同条款,
            h.供方编号, h.供方简称, h.供方名称, h.供方代表人, h.供方电话,
            h.需方简称, h.需方名称, h.需方代表人,
            h.部门名称, h.业务员名称, h.制单员名称,
            h.合计数量, h.合计金额, h.损耗率,
            h.签审状态, h.审批ok, h.备注, lines);
    }

    public async Task<string> GetNextNoAsync() =>
        await _seq.GetNextNoAsync("采购加工合同", "合同号", "CPJG");

    public async Task<CpjgDetailDto> CreateAsync(SaveCpjgRequest req)
    {
        var no = await GetNextNoAsync();
        var h = new 采购加工合同 { 合同号 = no, 合同类型 = 合同类型值 };
        CopyHeader(h, req);
        _db.采购加工合同s.Add(h);
        AddLines(no, req.Lines);
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<CpjgDetailDto?> UpdateAsync(string no, SaveCpjgRequest req)
    {
        var h = await _db.采购加工合同s.FirstOrDefaultAsync(x => x.合同号 == no);
        if (h == null) return null;
        CopyHeader(h, req);
        var old = await _db.采购加工合同明细s.Where(x => x.合同号 == no).ToListAsync();
        _db.采购加工合同明细s.RemoveRange(old);
        AddLines(no, req.Lines);
        await _db.SaveChangesAsync();
        return await GetAsync(no);
    }

    public async Task<bool> DeleteAsync(string no)
    {
        var h = await _db.采购加工合同s.FirstOrDefaultAsync(x => x.合同号 == no);
        if (h == null) return false;
        var lines = await _db.采购加工合同明细s.Where(x => x.合同号 == no).ToListAsync();
        _db.采购加工合同明细s.RemoveRange(lines);
        _db.采购加工合同s.Remove(h);
        await _db.SaveChangesAsync();
        return true;
    }

    private static void CopyHeader(采购加工合同 h, SaveCpjgRequest req)
    {
        h.订单号 = req.订单号;
        h.日期 = req.日期;
        h.交货日期 = req.交货日期;
        h.品名简述 = req.品名简述;
        h.签订地址 = req.签订地址;
        h.合同条款 = req.合同条款;
        h.供方编号 = req.供方编号;
        h.供方简称 = req.供方简称;
        h.供方名称 = req.供方名称;
        h.供方代表人 = req.供方代表人;
        h.供方电话 = req.供方电话;
        h.需方简称 = req.需方简称;
        h.需方名称 = req.需方名称;
        h.需方代表人 = req.需方代表人;
        h.部门名称 = req.部门名称;
        h.业务员名称 = req.业务员名称;
        h.制单员名称 = req.制单员名称;
        h.合计数量 = req.合计数量;
        h.合计金额 = req.合计金额;
        h.损耗率 = req.损耗率;
        h.备注 = req.备注;
    }

    private void AddLines(string no, List<SaveCpjgLineRequest> lines)
    {
        for (int i = 0; i < lines.Count; i++)
        {
            var l = lines[i];
            _db.采购加工合同明细s.Add(new 采购加工合同明细
            {
                合同号 = no,
                序号 = string.IsNullOrWhiteSpace(l.序号) ? (i + 1).ToString() : l.序号,
                产品编号 = l.产品编号,
                产品名称 = l.产品名称,
                产品规格 = l.产品规格,
                颜色 = l.颜色,
                花型编号 = l.花型编号,
                外型尺寸 = l.外型尺寸,
                门幅 = l.门幅,
                克重 = l.克重,
                数量 = l.数量,
                数量单位 = l.数量单位,
                计价方式 = l.计价方式,
                含税单价 = l.含税单价,
                含税金额 = l.含税金额,
                坯布需用量 = l.坯布需用量,
                坯布数量 = l.坯布数量,
                入库数量 = l.入库数量,
                交货时间 = l.交货时间,
                工序 = l.工序,
                加工类型 = l.加工类型,
                备注 = l.备注,
            });
        }
    }
}
