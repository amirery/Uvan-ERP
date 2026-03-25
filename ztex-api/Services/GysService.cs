using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record GysListItem(
    string 供应商id, string? 供应商编号, DateTime? 填表日期, string? 供应商名称,
    string? 供应商地址, string? 联系人, string? 联系电话,
    string? 供应商类型, string? 业务员名称, string? 签审状态);

public record GysDetailDto(
    string 供应商id, string? 供应商编号, DateTime? 填表日期, string? 供应商名称,
    string? 供应商地址, string? 法人名称, string? 联系电话, string? 联系人,
    string? 注册资本额, string? 建厂登记日期, string? 占地面积,
    string? 开户银行, string? 银行账户, string? 质量认证体系,
    string? 企业固定资产, string? 员工人数, string? 年销售总额,
    string? 供应商类型, string? 首单采购产品,
    string? 质量把控流程, bool? 提交, string? 签审状态,
    string? 部门名称, string? 业务员名称);

public record SaveGysRequest(
    string? 供应商编号, DateTime? 填表日期, string? 供应商名称,
    string? 供应商地址, string? 法人名称, string? 联系电话, string? 联系人,
    string? 注册资本额, string? 建厂登记日期, string? 占地面积,
    string? 开户银行, string? 银行账户, string? 质量认证体系,
    string? 企业固定资产, string? 员工人数, string? 年销售总额,
    string? 供应商类型, string? 首单采购产品,
    string? 质量把控流程, string? 部门名称, string? 业务员名称);

public class GysService
{
    private readonly ZtexScaffoldContext _db;
    public GysService(ZtexScaffoldContext db) => _db = db;

    public async Task<PageResult<GysListItem>> ListAsync(int page, int pageSize, string? search)
    {
        var q = _db.供应商调查表s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x =>
                (x.供应商名称 != null && x.供应商名称.Contains(search)) ||
                (x.供应商编号 != null && x.供应商编号.Contains(search)) ||
                (x.联系人 != null && x.联系人.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(x => x.填表日期).ThenBy(x => x.供应商编号)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new GysListItem(
                x.供应商id, x.供应商编号, x.填表日期, x.供应商名称,
                x.供应商地址, x.联系人, x.联系电话,
                x.供应商类型, x.业务员名称, x.签审状态))
            .ToListAsync();
        return new PageResult<GysListItem>(items, total);
    }

    public async Task<GysDetailDto?> GetAsync(string id)
    {
        var x = await _db.供应商调查表s.FirstOrDefaultAsync(e => e.供应商id == id);
        return x == null ? null : ToDto(x);
    }

    public async Task<GysDetailDto> CreateAsync(SaveGysRequest req)
    {
        var e = new 供应商调查表 { 供应商id = Guid.NewGuid().ToString(), 填表日期 = DateTime.Now };
        Map(e, req);
        _db.供应商调查表s.Add(e);
        await _db.SaveChangesAsync();
        return ToDto(e);
    }

    public async Task<GysDetailDto?> UpdateAsync(string id, SaveGysRequest req)
    {
        var e = await _db.供应商调查表s.FirstOrDefaultAsync(x => x.供应商id == id);
        if (e == null) return null;
        Map(e, req);
        await _db.SaveChangesAsync();
        return ToDto(e);
    }

    public async Task<bool> DeleteAsync(string id)
    {
        var e = await _db.供应商调查表s.FirstOrDefaultAsync(x => x.供应商id == id);
        if (e == null) return false;
        _db.供应商调查表s.Remove(e);
        await _db.SaveChangesAsync();
        return true;
    }

    private static void Map(供应商调查表 e, SaveGysRequest r)
    {
        e.供应商编号 = r.供应商编号; e.填表日期 = r.填表日期; e.供应商名称 = r.供应商名称;
        e.供应商地址 = r.供应商地址; e.法人名称 = r.法人名称; e.联系电话 = r.联系电话;
        e.联系人 = r.联系人; e.注册资本额 = r.注册资本额; e.建厂登记日期 = r.建厂登记日期;
        e.占地面积 = r.占地面积; e.开户银行 = r.开户银行; e.银行账户 = r.银行账户;
        e.质量认证体系 = r.质量认证体系; e.企业固定资产 = r.企业固定资产;
        e.员工人数 = r.员工人数; e.年销售总额 = r.年销售总额;
        e.供应商类型 = r.供应商类型; e.首单采购产品 = r.首单采购产品;
        e.质量把控流程 = r.质量把控流程; e.部门名称 = r.部门名称; e.业务员名称 = r.业务员名称;
    }

    private static GysDetailDto ToDto(供应商调查表 x) => new(
        x.供应商id, x.供应商编号, x.填表日期, x.供应商名称,
        x.供应商地址, x.法人名称, x.联系电话, x.联系人,
        x.注册资本额, x.建厂登记日期, x.占地面积,
        x.开户银行, x.银行账户, x.质量认证体系,
        x.企业固定资产, x.员工人数, x.年销售总额,
        x.供应商类型, x.首单采购产品,
        x.质量把控流程, x.提交, x.签审状态,
        x.部门名称, x.业务员名称);
}
