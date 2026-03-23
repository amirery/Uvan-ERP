using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class AmzSkuServiceTests
{
    private static AmzSkuService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new AmzSkuService(db);
    }

    [Fact]
    public async Task CreateAsync_ReturnsFnsku()
    {
        var svc = Svc(out _);
        var req = new SaveAmzSkuRequest { Sku = "SKU-A01", 产品中文名称 = "格子毛毯", 装箱数 = 12 };

        await svc.CreateAsync("FNSKU-001", req);
        var result = await svc.GetAsync("FNSKU-001");

        result.Should().NotBeNull();
        result!.Sku.Should().Be("SKU-A01");
        result.产品中文名称.Should().Be("格子毛毯");
    }

    [Fact]
    public async Task GetAsync_Unknown_ReturnsNull()
    {
        var svc = Svc(out _);
        (await svc.GetAsync("NOTEXIST")).Should().BeNull();
    }

    [Fact]
    public async Task ListAsync_FiltersSearch()
    {
        var svc = Svc(out _);
        await svc.CreateAsync("FNSKU-002", new SaveAmzSkuRequest { Sku = "SKU-B01", 产品中文名称 = "条纹被子" });
        await svc.CreateAsync("FNSKU-003", new SaveAmzSkuRequest { Sku = "SKU-C01", 产品中文名称 = "纯色枕套" });

        var result = await svc.ListAsync(1, 20, "条纹");
        result.Total.Should().Be(1);
        result.Items[0].产品中文名称.Should().Be("条纹被子");
    }

    [Fact]
    public async Task UpdateAsync_ChangesFields()
    {
        var svc = Svc(out _);
        await svc.CreateAsync("FNSKU-004", new SaveAmzSkuRequest { 产品中文名称 = "旧品", 装箱数 = 6 });

        await svc.UpdateAsync("FNSKU-004", new SaveAmzSkuRequest { 产品中文名称 = "新品", 装箱数 = 12 });
        var result = await svc.GetAsync("FNSKU-004");

        result!.产品中文名称.Should().Be("新品");
        result.装箱数.Should().Be(12);
    }

    [Fact]
    public async Task UpdateAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.UpdateAsync("NOTEXIST", new SaveAmzSkuRequest());
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task DeleteAsync_RemovesRecord()
    {
        var svc = Svc(out _);
        await svc.CreateAsync("FNSKU-005", new SaveAmzSkuRequest { Sku = "S" });

        await svc.DeleteAsync("FNSKU-005");

        (await svc.GetAsync("FNSKU-005")).Should().BeNull();
    }

    [Fact]
    public async Task DeleteAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.DeleteAsync("NOTEXIST");
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }
}
