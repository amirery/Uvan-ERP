using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class PmcServiceTests
{
    private static PmcService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new PmcService(db);
    }

    [Fact]
    public async Task CreateAsync_ReturnsNewRecord()
    {
        var svc = Svc(out _);
        var req = new SavePmcRequest("ORD001", new DateTime(2026, 3, 1), "裁剪", 500, "张三");
        var result = await svc.CreateAsync(req);

        result.Should().NotBeNull();
        result.Id.Should().BeGreaterThan(0);
        result.订单号.Should().Be("ORD001");
        result.生产数量.Should().Be(500);
    }

    [Fact]
    public async Task GetAsync_ReturnsRecord()
    {
        var svc = Svc(out _);
        var created = await svc.CreateAsync(new SavePmcRequest("ORD002", DateTime.Today, "缝纫", 200, "李四"));
        var result = await svc.GetAsync(created.Id);

        result.Should().NotBeNull();
        result!.订单号.Should().Be("ORD002");
    }

    [Fact]
    public async Task GetAsync_Unknown_ReturnsNull()
    {
        var svc = Svc(out _);
        (await svc.GetAsync(99999)).Should().BeNull();
    }

    [Fact]
    public async Task UpdateAsync_ChangesFields()
    {
        var svc = Svc(out _);
        var created = await svc.CreateAsync(new SavePmcRequest("ORD003", DateTime.Today, "裁剪", 100, "王五"));
        var updated = await svc.UpdateAsync(created.Id, new SavePmcRequest("ORD003-B", DateTime.Today, "缝纫", 150, "王五"));

        updated.Should().NotBeNull();
        updated!.订单号.Should().Be("ORD003-B");
        updated.生产数量.Should().Be(150);
    }

    [Fact]
    public async Task UpdateAsync_Unknown_ReturnsNull()
    {
        var svc = Svc(out _);
        var result = await svc.UpdateAsync(99999, new SavePmcRequest(null, null, null, null, null));
        result.Should().BeNull();
    }

    [Fact]
    public async Task DeleteAsync_RemovesRecord()
    {
        var svc = Svc(out _);
        var created = await svc.CreateAsync(new SavePmcRequest("ORD004", DateTime.Today, "包装", 50, "赵六"));
        var result = await svc.DeleteAsync(created.Id);

        result.Should().BeTrue();
        (await svc.GetAsync(created.Id)).Should().BeNull();
    }

    [Fact]
    public async Task DeleteAsync_Unknown_ReturnsFalse()
    {
        var svc = Svc(out _);
        (await svc.DeleteAsync(99999)).Should().BeFalse();
    }

    [Fact]
    public async Task ListAsync_FiltersByType()
    {
        var svc = Svc(out _);
        await svc.CreateAsync(new SavePmcRequest("ORD005", DateTime.Today, "裁剪", 100, "A"));
        await svc.CreateAsync(new SavePmcRequest("ORD006", DateTime.Today, "缝纫", 200, "B"));

        var result = await svc.ListAsync(1, 20, null, "裁剪");
        result.Total.Should().Be(1);
        result.Items[0].类型.Should().Be("裁剪");
    }
}
