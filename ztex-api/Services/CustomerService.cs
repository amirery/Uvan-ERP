using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record CustomerListItem(
    string CustomerNo,
    string? ShortName,
    string? FullName,
    string? EnglishName,
    string? Type,
    string? Country,
    string? Contact,
    string? Phone,
    bool? Disabled
);

public record CustomerDetail(
    string CustomerNo,
    string? ShortName,
    string? FullName,
    string? EnglishName,
    string? Phone,
    string? Fax,
    string? Mobile,
    string? Email,
    string? Website,
    string? Address,
    string? EnglishAddress,
    string? Country,
    string? Province,
    string? City,
    string? PostCode,
    string? Type,
    string? Contact,
    string? LegalRep,
    string? Bank,
    string? BankAccount,
    string? Remark,
    bool? Disabled,
    DateTime? CreatedDate
);

public record SaveCustomerRequest(
    string CustomerNo,
    string? ShortName,
    string? FullName,
    string? EnglishName,
    string? Phone,
    string? Fax,
    string? Mobile,
    string? Email,
    string? Website,
    string? Address,
    string? EnglishAddress,
    string? Country,
    string? Province,
    string? City,
    string? PostCode,
    string? Type,
    string? Contact,
    string? LegalRep,
    string? Bank,
    string? BankAccount,
    string? Remark
);

public class CustomerService
{
    private readonly ZtexScaffoldContext _db;

    public CustomerService(ZtexScaffoldContext db) => _db = db;

    public async Task<PageResult<CustomerListItem>> GetListAsync(
        int page, int pageSize, string? search, string? type, bool? disabled)
    {
        var q = _db.客户表s.AsQueryable();

        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(c =>
                (c.客户编号 != null && c.客户编号.Contains(search)) ||
                (c.客户简称 != null && c.客户简称.Contains(search)) ||
                (c.客户名称 != null && c.客户名称.Contains(search)) ||
                (c.英文名称 != null && c.英文名称.Contains(search)));

        if (!string.IsNullOrWhiteSpace(type))
            q = q.Where(c => c.客户类型 == type);

        if (disabled.HasValue)
            q = q.Where(c => c.停用 == disabled.Value);
        else
            q = q.Where(c => c.停用 != true && c.删除 != true);

        var total = await q.CountAsync();
        var items = await q
            .OrderBy(c => c.客户编号)
            .Skip((page - 1) * pageSize)
            .Take(pageSize)
            .Select(c => new CustomerListItem(
                c.客户编号, c.客户简称, c.客户名称,
                c.英文名称, c.客户类型, c.国别,
                c.客户联系人, c.客户电话, c.停用))
            .ToListAsync();

        return new PageResult<CustomerListItem>(items, total);
    }

    public async Task<List<CustomerListItem>> SearchAsync(string keyword, int limit = 30)
    {
        return await _db.客户表s
            .Where(c => c.停用 != true && c.删除 != true &&
                ((c.客户简称 != null && c.客户简称.Contains(keyword)) ||
                 (c.客户编号 != null && c.客户编号.Contains(keyword)) ||
                 (c.客户名称 != null && c.客户名称.Contains(keyword))))
            .OrderBy(c => c.客户编号)
            .Take(limit)
            .Select(c => new CustomerListItem(
                c.客户编号, c.客户简称, c.客户名称,
                c.英文名称, c.客户类型, c.国别,
                c.客户联系人, c.客户电话, c.停用))
            .ToListAsync();
    }

    public async Task<CustomerDetail?> GetByIdAsync(string customerNo)
    {
        var c = await _db.客户表s.FirstOrDefaultAsync(x => x.客户编号 == customerNo);
        return c == null ? null : Map(c);
    }

    public async Task<CustomerDetail> CreateAsync(SaveCustomerRequest req)
    {
        if (await _db.客户表s.AnyAsync(c => c.客户编号 == req.CustomerNo))
            throw new InvalidOperationException($"客户编号 '{req.CustomerNo}' 已存在");

        if (!string.IsNullOrEmpty(req.ShortName) &&
            await _db.客户表s.AnyAsync(c => c.客户简称 == req.ShortName))
            throw new InvalidOperationException($"客户简称 '{req.ShortName}' 已存在");

        var entity = new 客户表
        {
            客户编号 = req.CustomerNo,
            客户简称 = req.ShortName,
            客户名称 = req.FullName,
            英文名称 = req.EnglishName,
            客户电话 = req.Phone,
            客户传真 = req.Fax,
            移动电话 = req.Mobile,
            电子邮件 = req.Email,
            客户网址 = req.Website,
            客户地址 = req.Address,
            英文地址 = req.EnglishAddress,
            国别 = req.Country,
            省份 = req.Province,
            城市 = req.City,
            客户邮编 = req.PostCode,
            客户类型 = req.Type,
            客户联系人 = req.Contact,
            法定代表人 = req.LegalRep,
            开户银行 = req.Bank,
            银行帐号 = req.BankAccount,
            备注 = req.Remark,
            新建日期 = DateTime.Now,
            停用 = false,
            删除 = false,
        };

        _db.客户表s.Add(entity);
        await _db.SaveChangesAsync();
        return Map(entity);
    }

    public async Task<CustomerDetail> UpdateAsync(string customerNo, SaveCustomerRequest req)
    {
        var entity = await _db.客户表s.FirstOrDefaultAsync(c => c.客户编号 == customerNo)
            ?? throw new KeyNotFoundException($"客户 '{customerNo}' 不存在");

        if (!string.IsNullOrEmpty(req.ShortName) && req.ShortName != entity.客户简称 &&
            await _db.客户表s.AnyAsync(c => c.客户简称 == req.ShortName && c.客户编号 != customerNo))
            throw new InvalidOperationException($"客户简称 '{req.ShortName}' 已被其他客户使用");

        entity.客户简称 = req.ShortName;
        entity.客户名称 = req.FullName;
        entity.英文名称 = req.EnglishName;
        entity.客户电话 = req.Phone;
        entity.客户传真 = req.Fax;
        entity.移动电话 = req.Mobile;
        entity.电子邮件 = req.Email;
        entity.客户网址 = req.Website;
        entity.客户地址 = req.Address;
        entity.英文地址 = req.EnglishAddress;
        entity.国别 = req.Country;
        entity.省份 = req.Province;
        entity.城市 = req.City;
        entity.客户邮编 = req.PostCode;
        entity.客户类型 = req.Type;
        entity.客户联系人 = req.Contact;
        entity.法定代表人 = req.LegalRep;
        entity.开户银行 = req.Bank;
        entity.银行帐号 = req.BankAccount;
        entity.备注 = req.Remark;
        entity.最新修改日期 = DateTime.Now;

        await _db.SaveChangesAsync();
        return Map(entity);
    }

    public async Task ToggleDisabledAsync(string customerNo, bool disabled)
    {
        var entity = await _db.客户表s.FirstOrDefaultAsync(c => c.客户编号 == customerNo)
            ?? throw new KeyNotFoundException($"客户 '{customerNo}' 不存在");
        entity.停用 = disabled;
        entity.最新修改日期 = DateTime.Now;
        await _db.SaveChangesAsync();
    }

    private static CustomerDetail Map(客户表 c) => new(
        CustomerNo: c.客户编号,
        ShortName: c.客户简称,
        FullName: c.客户名称,
        EnglishName: c.英文名称,
        Phone: c.客户电话,
        Fax: c.客户传真,
        Mobile: c.移动电话,
        Email: c.电子邮件,
        Website: c.客户网址,
        Address: c.客户地址,
        EnglishAddress: c.英文地址,
        Country: c.国别,
        Province: c.省份,
        City: c.城市,
        PostCode: c.客户邮编,
        Type: c.客户类型,
        Contact: c.客户联系人,
        LegalRep: c.法定代表人,
        Bank: c.开户银行,
        BankAccount: c.银行帐号,
        Remark: c.备注,
        Disabled: c.停用,
        CreatedDate: c.新建日期
    );
}
