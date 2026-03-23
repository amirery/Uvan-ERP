using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class AmzOrderServiceTests
{
    private static AmzOrderService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new AmzOrderService(db);
    }

    [Fact]
    public async Task CreateAsync_ReturnsId()
    {
        var svc = Svc(out _);
        var req = new SaveAmzOrderRequest
        {
            订单号 = "AMZ-001", 花型中文名称 = "格子布", 数量 = 50, Sku = "SKU-001"
        };

        var id = await svc.CreateAsync(req);
        id.Should().BeGreaterThan(0);

        var result = await svc.GetAsync(id);
        result.Should().NotBeNull();
        result!.订单号.Should().Be("AMZ-001");
        result.数量.Should().Be(50);
    }

    [Fact]
    public async Task GetAsync_Unknown_ReturnsNull()
    {
        var svc = Svc(out _);
        (await svc.GetAsync(99999)).Should().BeNull();
    }

    [Fact]
    public async Task ListAsync_FiltersSearch()
    {
        var svc = Svc(out _);
        await svc.CreateAsync(new SaveAmzOrderRequest { 订单号 = "AMZ-002", 花型中文名称 = "条纹布" });
        await svc.CreateAsync(new SaveAmzOrderRequest { 订单号 = "AMZ-003", 花型中文名称 = "纯色布" });

        var result = await svc.ListAsync(1, 20, "条纹");
        result.Total.Should().Be(1);
        result.Items[0].花型中文名称.Should().Be("条纹布");
    }

    [Fact]
    public async Task UpdateAsync_ChangesFields()
    {
        var svc = Svc(out _);
        var id = await svc.CreateAsync(new SaveAmzOrderRequest { 订单号 = "AMZ-004", 数量 = 10 });

        await svc.UpdateAsync(id, new SaveAmzOrderRequest { 订单号 = "AMZ-004B", 数量 = 20 });
        var result = await svc.GetAsync(id);

        result!.订单号.Should().Be("AMZ-004B");
        result.数量.Should().Be(20);
    }

    [Fact]
    public async Task UpdateAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.UpdateAsync(99999, new SaveAmzOrderRequest());
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task DeleteAsync_RemovesRecord()
    {
        var svc = Svc(out _);
        var id = await svc.CreateAsync(new SaveAmzOrderRequest { 订单号 = "AMZ-005" });

        await svc.DeleteAsync(id);

        (await svc.GetAsync(id)).Should().BeNull();
    }

    [Fact]
    public async Task DeleteAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.DeleteAsync(99999);
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }
}
