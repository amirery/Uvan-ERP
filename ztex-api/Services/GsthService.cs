using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record GsthListItem(int Id, string? 简码, string? 简称, string 中文名称, string? 英文名称, bool? 默认);

public record GsthDetailDto(
    int Id, string? 简码, string? 简称, string? 中文名称, string? 英文名称, string? 英文全称,
    string? 中文地址, string? 英文地址, string? 公司代码, string? 海关代码,
    string? 法人代表, string? 委托代理人, string? 总经理,
    string? 电话, string? 传真, string? 邮编, string? 公司网址, string? 电子邮件,
    string? 开户银行, string? 国外开户银行, string? 开户行地址, string? Swifbic,
    string? 税号, string? 国内帐号, string? 国外帐号,
    string? 受益人资料, string? 受益人2, bool? 默认, string? 类型);

public record SaveGsthRequest(
    string? 简码, string? 简称, string? 中文名称, string? 英文名称, string? 英文全称,
    string? 中文地址, string? 英文地址, string? 公司代码, string? 海关代码,
    string? 法人代表, string? 委托代理人, string? 总经理,
    string? 电话, string? 传真, string? 邮编, string? 公司网址, string? 电子邮件,
    string? 开户银行, string? 国外开户银行, string? 开户行地址, string? Swifbic,
    string? 税号, string? 国内帐号, string? 国外帐号,
    string? 受益人资料, string? 受益人2, bool? 默认, string? 类型);

public class GsthService
{
    private readonly ZtexScaffoldContext _db;
    public GsthService(ZtexScaffoldContext db) => _db = db;

    public async Task<List<GsthListItem>> ListAsync()
        => await _db.公司名称s
            .OrderByDescending(x => x.默认).ThenBy(x => x.简码)
            .Select(x => new GsthListItem(x.Id, x.简码, x.简称, x.中文名称, x.英文名称, x.默认))
            .ToListAsync();

    public async Task<GsthDetailDto?> GetAsync(int id)
    {
        var x = await _db.公司名称s.FirstOrDefaultAsync(e => e.Id == id);
        return x == null ? null : ToDto(x);
    }

    public async Task<GsthDetailDto> CreateAsync(SaveGsthRequest req)
    {
        var e = new 公司名称 { 中文名称 = req.中文名称 ?? "" };
        Map(e, req);
        _db.公司名称s.Add(e);
        await _db.SaveChangesAsync();
        return ToDto(e);
    }

    public async Task<GsthDetailDto?> UpdateAsync(int id, SaveGsthRequest req)
    {
        var e = await _db.公司名称s.FirstOrDefaultAsync(x => x.Id == id);
        if (e == null) return null;
        Map(e, req);
        await _db.SaveChangesAsync();
        return ToDto(e);
    }

    public async Task<bool> DeleteAsync(int id)
    {
        var e = await _db.公司名称s.FirstOrDefaultAsync(x => x.Id == id);
        if (e == null) return false;
        _db.公司名称s.Remove(e);
        await _db.SaveChangesAsync();
        return true;
    }

    private static void Map(公司名称 e, SaveGsthRequest r)
    {
        e.简码 = r.简码; e.简称 = r.简称; e.中文名称 = r.中文名称 ?? e.中文名称;
        e.英文名称 = r.英文名称; e.英文全称 = r.英文全称;
        e.中文地址 = r.中文地址; e.英文地址 = r.英文地址;
        e.公司代码 = r.公司代码; e.海关代码 = r.海关代码;
        e.法人代表 = r.法人代表; e.委托代理人 = r.委托代理人; e.总经理 = r.总经理;
        e.电话 = r.电话; e.传真 = r.传真; e.邮编 = r.邮编;
        e.公司网址 = r.公司网址; e.电子邮件 = r.电子邮件;
        e.开户银行 = r.开户银行; e.国外开户银行 = r.国外开户银行;
        e.开户行地址 = r.开户行地址; e.Swifbic = r.Swifbic;
        e.税号 = r.税号; e.国内帐号 = r.国内帐号; e.国外帐号 = r.国外帐号;
        e.受益人资料 = r.受益人资料; e.受益人2 = r.受益人2;
        e.默认 = r.默认; e.类型 = r.类型;
    }

    private static GsthDetailDto ToDto(公司名称 x) => new(
        x.Id, x.简码, x.简称, x.中文名称, x.英文名称, x.英文全称,
        x.中文地址, x.英文地址, x.公司代码, x.海关代码,
        x.法人代表, x.委托代理人, x.总经理,
        x.电话, x.传真, x.邮编, x.公司网址, x.电子邮件,
        x.开户银行, x.国外开户银行, x.开户行地址, x.Swifbic,
        x.税号, x.国内帐号, x.国外帐号,
        x.受益人资料, x.受益人2, x.默认, x.类型);
}
