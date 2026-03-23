using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class ShoukuanServiceTests
{
    private static ShoukuanService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new ShoukuanService(db, null!);
    }

    [Fact]
    public async Task GetAsync_ReturnsRecord()
    {
        var svc = Svc(out var db);
        db.收款记录s.Add(new 收款记录 { 收款编号 = "SKR001", 客户名称 = "客A", 金额 = 10000, 账目类别 = "收款" });
        await db.SaveChangesAsync();

        var result = await svc.GetAsync("SKR001");

        result.Should().NotBeNull();
        result!.客户名称.Should().Be("客A");
        result.金额.Should().Be(10000);
    }

    [Fact]
    public async Task GetAsync_Unknown_ReturnsNull()
    {
        var svc = Svc(out _);
        (await svc.GetAsync("NOTEXIST")).Should().BeNull();
    }

    [Fact]
    public async Task GetListAsync_FiltersSearch()
    {
        var svc = Svc(out var db);
        db.收款记录s.AddRange(
            new 收款记录 { 收款编号 = "SKR002", 客户名称 = "Alpha公司", 账目类别 = "收款" },
            new 收款记录 { 收款编号 = "SKR003", 客户名称 = "Beta公司", 账目类别 = "收款" });
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, "Alpha", null);
        result.Total.Should().Be(1);
        result.Items[0].客户名称.Should().Be("Alpha公司");
    }

    [Fact]
    public async Task GetListAsync_FiltersByCompleted()
    {
        var svc = Svc(out var db);
        db.收款记录s.AddRange(
            new 收款记录 { 收款编号 = "SKR004", 完成 = true, 账目类别 = "收款" },
            new 收款记录 { 收款编号 = "SKR005", 完成 = false, 账目类别 = "收款" });
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, null, true);
        result.Total.Should().Be(1);
        result.Items[0].收款编号.Should().Be("SKR004");
    }

    [Fact]
    public async Task UpdateAsync_ChangesFields()
    {
        var svc = Svc(out var db);
        db.收款记录s.Add(new 收款记录 { 收款编号 = "SKR006", 客户名称 = "Old", 金额 = 1000, 账目类别 = "收款" });
        await db.SaveChangesAsync();

        var req = new SaveShoukuanRequest(DateTime.Today, "收款", null, null, null, null, null, 2000m, null, null, null, null, null, null, null, null, "New客户");
        var result = await svc.UpdateAsync("SKR006", req);

        result.客户名称.Should().Be("New客户");
        result.金额.Should().Be(2000);
    }

    [Fact]
    public async Task UpdateAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.UpdateAsync("NOTEXIST", new SaveShoukuanRequest(null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null));
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task DeleteAsync_RemovesRecord()
    {
        var svc = Svc(out var db);
        db.收款记录s.Add(new 收款记录 { 收款编号 = "SKR007", 账目类别 = "收款" });
        await db.SaveChangesAsync();

        await svc.DeleteAsync("SKR007");

        db.收款记录s.Any(x => x.收款编号 == "SKR007").Should().BeFalse();
    }

    [Fact]
    public async Task DeleteAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.DeleteAsync("NOTEXIST");
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }
}
