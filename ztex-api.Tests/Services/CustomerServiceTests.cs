using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class CustomerServiceTests
{
    private static CustomerService CreateService(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new CustomerService(db);
    }

    private static SaveCustomerRequest MakeRequest(
        string no = "C001",
        string shortName = "测试客户",
        string? fullName = "测试客户有限公司",
        string? type = "外贸") =>
        new(
            CustomerNo: no,
            ShortName: shortName,
            FullName: fullName,
            EnglishName: "Test Co Ltd",
            Phone: "021-12345678",
            Fax: null,
            Mobile: "13800138000",
            Email: "test@test.com",
            Website: null,
            Address: "上海市",
            EnglishAddress: null,
            Country: "中国",
            Province: "上海",
            City: "上海",
            PostCode: "200000",
            Type: type,
            Contact: "张三",
            LegalRep: null,
            Bank: null,
            BankAccount: null,
            Remark: null
        );

    // -----------------------------------------------------------------------
    // CreateAsync
    // -----------------------------------------------------------------------

    [Fact]
    public async Task CreateAsync_ReturnsNewCustomer()
    {
        var svc = CreateService(out _);
        var req = MakeRequest("C001", "新客户");

        var result = await svc.CreateAsync(req);

        result.Should().NotBeNull();
        result.CustomerNo.Should().Be("C001");
        result.ShortName.Should().Be("新客户");
        result.FullName.Should().Be("测试客户有限公司");
        result.Disabled.Should().BeFalse();
        result.CreatedDate.Should().NotBeNull();
    }

    [Fact]
    public async Task CreateAsync_DuplicateNo_Throws()
    {
        var svc = CreateService(out _);
        await svc.CreateAsync(MakeRequest("C002", "客户A"));

        var act = async () => await svc.CreateAsync(MakeRequest("C002", "客户B"));

        await act.Should().ThrowAsync<InvalidOperationException>()
            .WithMessage("*C002*");
    }

    [Fact]
    public async Task CreateAsync_DuplicateShortName_Throws()
    {
        var svc = CreateService(out _);
        await svc.CreateAsync(MakeRequest("C003", "重复简称"));

        var act = async () => await svc.CreateAsync(MakeRequest("C004", "重复简称"));

        await act.Should().ThrowAsync<InvalidOperationException>()
            .WithMessage("*重复简称*");
    }

    // -----------------------------------------------------------------------
    // GetByIdAsync
    // -----------------------------------------------------------------------

    [Fact]
    public async Task GetByIdAsync_ReturnsCustomer()
    {
        var svc = CreateService(out _);
        await svc.CreateAsync(MakeRequest("C010", "查询客户"));

        var result = await svc.GetByIdAsync("C010");

        result.Should().NotBeNull();
        result!.CustomerNo.Should().Be("C010");
        result.ShortName.Should().Be("查询客户");
    }

    [Fact]
    public async Task GetByIdAsync_Unknown_ReturnsNull()
    {
        var svc = CreateService(out _);

        var result = await svc.GetByIdAsync("NONEXISTENT");

        result.Should().BeNull();
    }

    // -----------------------------------------------------------------------
    // UpdateAsync
    // -----------------------------------------------------------------------

    [Fact]
    public async Task UpdateAsync_ChangesFields()
    {
        var svc = CreateService(out _);
        await svc.CreateAsync(MakeRequest("C020", "旧简称", "旧名称"));

        var updateReq = MakeRequest("C020", "新简称", "新名称");
        var updated = await svc.UpdateAsync("C020", updateReq);

        updated.ShortName.Should().Be("新简称");
        updated.FullName.Should().Be("新名称");
    }

    [Fact]
    public async Task UpdateAsync_DuplicateShortName_Throws()
    {
        var svc = CreateService(out _);
        await svc.CreateAsync(MakeRequest("C021", "已存在简称"));
        await svc.CreateAsync(MakeRequest("C022", "另一客户"));

        var act = async () =>
            await svc.UpdateAsync("C022", MakeRequest("C022", "已存在简称"));

        await act.Should().ThrowAsync<InvalidOperationException>()
            .WithMessage("*已存在简称*");
    }

    // -----------------------------------------------------------------------
    // ToggleDisabledAsync
    // -----------------------------------------------------------------------

    [Fact]
    public async Task ToggleDisabledAsync_SetsFlag()
    {
        var svc = CreateService(out var db);
        await svc.CreateAsync(MakeRequest("C030", "启停测试"));

        await svc.ToggleDisabledAsync("C030", true);

        var entity = await db.客户表s.FindAsync("C030");
        entity!.停用.Should().BeTrue();

        await svc.ToggleDisabledAsync("C030", false);
        await db.Entry(entity).ReloadAsync();
        entity.停用.Should().BeFalse();
    }

    // -----------------------------------------------------------------------
    // GetListAsync
    // -----------------------------------------------------------------------

    [Fact]
    public async Task GetListAsync_ExcludesDisabledAndDeleted()
    {
        var svc = CreateService(out var db);

        // Active customer — should appear
        db.客户表s.Add(new 客户表 { 客户编号 = "A001", 客户简称 = "正常客户", 停用 = false, 删除 = false });
        // Disabled customer — should be excluded by default
        db.客户表s.Add(new 客户表 { 客户编号 = "A002", 客户简称 = "已停用客户", 停用 = true, 删除 = false });
        // Deleted customer — should be excluded by default
        db.客户表s.Add(new 客户表 { 客户编号 = "A003", 客户简称 = "已删除客户", 停用 = false, 删除 = true });
        await db.SaveChangesAsync();

        // Pass disabled=null to trigger the default filter
        var result = await svc.GetListAsync(1, 20, null, null, null);

        result.Total.Should().Be(1);
        result.Items.Single().CustomerNo.Should().Be("A001");
    }

    [Fact]
    public async Task GetListAsync_WhenDisabledFilterTrue_ReturnsOnlyDisabled()
    {
        var svc = CreateService(out var db);
        db.客户表s.Add(new 客户表 { 客户编号 = "B001", 客户简称 = "正常", 停用 = false, 删除 = false });
        db.客户表s.Add(new 客户表 { 客户编号 = "B002", 客户简称 = "停用", 停用 = true, 删除 = false });
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, null, null, true);

        result.Total.Should().Be(1);
        result.Items.Single().CustomerNo.Should().Be("B002");
    }

    // -----------------------------------------------------------------------
    // SearchAsync
    // -----------------------------------------------------------------------

    [Fact]
    public async Task SearchAsync_FiltersByKeyword()
    {
        var svc = CreateService(out var db);
        db.客户表s.AddRange(
            new 客户表 { 客户编号 = "S001", 客户简称 = "Alpha客户", 停用 = false, 删除 = false },
            new 客户表 { 客户编号 = "S002", 客户简称 = "Beta客户",  停用 = false, 删除 = false }
        );
        await db.SaveChangesAsync();

        var result = await svc.SearchAsync("Alpha");

        result.Should().ContainSingle();
        result[0].CustomerNo.Should().Be("S001");
    }

    [Fact]
    public async Task SearchAsync_ExcludesDisabledAndDeleted()
    {
        var svc = CreateService(out var db);
        db.客户表s.AddRange(
            new 客户表 { 客户编号 = "T001", 客户简称 = "可见客户",   停用 = false, 删除 = false },
            new 客户表 { 客户编号 = "T002", 客户简称 = "停用客户T",  停用 = true,  删除 = false },
            new 客户表 { 客户编号 = "T003", 客户简称 = "删除客户T",  停用 = false, 删除 = true  }
        );
        await db.SaveChangesAsync();

        var result = await svc.SearchAsync("客户");

        result.Should().ContainSingle(x => x.CustomerNo == "T001");
    }
}
