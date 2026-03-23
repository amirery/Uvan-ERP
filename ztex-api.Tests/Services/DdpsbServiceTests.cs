using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class DdpsbServiceTests
{
    private static DdpsbService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new DdpsbService(db, null!);
    }

    [Fact]
    public async Task GetAsync_ReturnsRecord()
    {
        var svc = Svc(out var db);
        db.订单评审表s.Add(new 订单评审表 { 评审号 = "DDPS001", 客户简称 = "客A", 产品名称 = "外套" });
        await db.SaveChangesAsync();

        var result = await svc.GetAsync("DDPS001");

        result.Should().NotBeNull();
        result!.客户简称.Should().Be("客A");
        result.产品名称.Should().Be("外套");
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
        db.订单评审表s.AddRange(
            new 订单评审表 { 评审号 = "DDPS002", 客户简称 = "Alpha" },
            new 订单评审表 { 评审号 = "DDPS003", 客户简称 = "Beta" });
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, "Alpha", null);
        result.Total.Should().Be(1);
        result.Items[0].客户简称.Should().Be("Alpha");
    }

    [Fact]
    public async Task GetListAsync_FiltersByCompleted()
    {
        var svc = Svc(out var db);
        db.订单评审表s.AddRange(
            new 订单评审表 { 评审号 = "DDPS004", 完成 = true },
            new 订单评审表 { 评审号 = "DDPS005", 完成 = false });
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, null, true);
        result.Total.Should().Be(1);
        result.Items[0].评审号.Should().Be("DDPS004");
    }

    [Fact]
    public async Task UpdateAsync_ChangesFields()
    {
        var svc = Svc(out var db);
        db.订单评审表s.Add(new 订单评审表 { 评审号 = "DDPS006", 客户简称 = "Old", 产品名称 = "旧品" });
        await db.SaveChangesAsync();

        var req = new SaveDdpsbRequest(DateTime.Today, "New", null, "新品", null, null, null, null, null, null, null, null);
        var result = await svc.UpdateAsync("DDPS006", req);

        result.客户简称.Should().Be("New");
        result.产品名称.Should().Be("新品");
    }

    [Fact]
    public async Task UpdateAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.UpdateAsync("NOTEXIST", new SaveDdpsbRequest(null, null, null, null, null, null, null, null, null, null, null, null));
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task DeleteAsync_RemovesRecord()
    {
        var svc = Svc(out var db);
        db.订单评审表s.Add(new 订单评审表 { 评审号 = "DDPS007" });
        await db.SaveChangesAsync();

        await svc.DeleteAsync("DDPS007");

        db.订单评审表s.Any(x => x.评审号 == "DDPS007").Should().BeFalse();
    }

    [Fact]
    public async Task DeleteAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.DeleteAsync("NOTEXIST");
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }
}
