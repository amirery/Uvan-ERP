using FluentAssertions;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class AmzShipServiceTests
{
    private static AmzShipService Svc(out ZtexApi.Models.Generated.ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new AmzShipService(db);
    }

    [Fact]
    public async Task CreateAsync_ReturnsUuid()
    {
        var svc = Svc(out _);
        var req = new SaveAmzShipRequest { 发货批次 = "BATCH-001", 品名 = "毛毯", 出货数量 = 100 };

        var uuid = await svc.CreateAsync(req);

        uuid.Should().NotBeNullOrEmpty();
        var result = await svc.GetAsync(uuid);
        result.Should().NotBeNull();
        result!.发货批次.Should().Be("BATCH-001");
        result.品名.Should().Be("毛毯");
        result.出货数量.Should().Be(100);
    }

    [Fact]
    public async Task GetAsync_Unknown_ReturnsNull()
    {
        var svc = Svc(out _);
        (await svc.GetAsync(Guid.NewGuid().ToString())).Should().BeNull();
    }

    [Fact]
    public async Task ListAsync_FiltersSearch()
    {
        var svc = Svc(out _);
        await svc.CreateAsync(new SaveAmzShipRequest { 发货批次 = "BATCH-002", 品名 = "条纹毛毯" });
        await svc.CreateAsync(new SaveAmzShipRequest { 发货批次 = "BATCH-003", 品名 = "纯色枕套" });

        var result = await svc.ListAsync(1, 20, "条纹");
        result.Total.Should().Be(1);
        result.Items[0].品名.Should().Be("条纹毛毯");
    }

    [Fact]
    public async Task UpdateAsync_ChangesFields()
    {
        var svc = Svc(out _);
        var uuid = await svc.CreateAsync(new SaveAmzShipRequest { 发货批次 = "BATCH-004", 出货数量 = 50 });

        await svc.UpdateAsync(uuid, new SaveAmzShipRequest { 发货批次 = "BATCH-004B", 出货数量 = 80 });
        var result = await svc.GetAsync(uuid);

        result!.发货批次.Should().Be("BATCH-004B");
        result.出货数量.Should().Be(80);
    }

    [Fact]
    public async Task UpdateAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.UpdateAsync(Guid.NewGuid().ToString(), new SaveAmzShipRequest());
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task DeleteAsync_RemovesRecord()
    {
        var svc = Svc(out _);
        var uuid = await svc.CreateAsync(new SaveAmzShipRequest { 发货批次 = "BATCH-005" });

        await svc.DeleteAsync(uuid);

        (await svc.GetAsync(uuid)).Should().BeNull();
    }

    [Fact]
    public async Task DeleteAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.DeleteAsync(Guid.NewGuid().ToString());
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }
}
