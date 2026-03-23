using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class QcServiceTests
{
    private static QcService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new QcService(db);
    }

    [Fact]
    public async Task CreateAsync_ReturnsUuid()
    {
        var svc = Svc(out _);
        var req = new SaveQcRequest
        {
            日期 = DateTime.Today, 检验员 = "质检员A", 订单号 = "ORD001",
            Lines = new List<SaveQcLineRequest>
            {
                new() { 序号 = "1", 工序 = "裁剪", 抽检数 = 50, 次品数 = 2 }
            }
        };

        var uuid = await svc.CreateAsync(req);

        uuid.Should().NotBeNullOrEmpty();
        var result = await svc.GetAsync(uuid);
        result.Should().NotBeNull();
        result!.检验员.Should().Be("质检员A");
        result.lines.Should().HaveCount(1);
    }

    [Fact]
    public async Task GetAsync_Unknown_ReturnsNull()
    {
        var svc = Svc(out _);
        (await svc.GetAsync(Guid.NewGuid().ToString())).Should().BeNull();
    }

    [Fact]
    public async Task UpdateAsync_ChangesFields()
    {
        var svc = Svc(out _);
        var uuid = await svc.CreateAsync(new SaveQcRequest { 检验员 = "Old", 订单号 = "ORD002", Lines = new() });

        await svc.UpdateAsync(uuid, new SaveQcRequest
        {
            检验员 = "New", 订单号 = "ORD002",
            Lines = new List<SaveQcLineRequest> { new() { 序号 = "1", 工序 = "缝纫" } }
        });
        var result = await svc.GetAsync(uuid);

        result!.检验员.Should().Be("New");
        result.lines.Should().HaveCount(1);
        result.lines[0].工序.Should().Be("缝纫");
    }

    [Fact]
    public async Task UpdateAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.UpdateAsync(Guid.NewGuid().ToString(), new SaveQcRequest());
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task DeleteAsync_RemovesAll()
    {
        var svc = Svc(out _);
        var uuid = await svc.CreateAsync(new SaveQcRequest
        {
            检验员 = "A", Lines = new List<SaveQcLineRequest> { new() { 序号 = "1" } }
        });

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

    [Fact]
    public async Task ListAsync_FiltersSearch()
    {
        var svc = Svc(out var db);
        db.半成品检验报告s.AddRange(
            new 半成品检验报告 { Uuid = Guid.NewGuid().ToString(), 检验员 = "Alice", 订单号 = "ORD-A" },
            new 半成品检验报告 { Uuid = Guid.NewGuid().ToString(), 检验员 = "Bob", 订单号 = "ORD-B" });
        await db.SaveChangesAsync();

        var result = await svc.ListAsync(1, 20, "Alice");
        result.Total.Should().Be(1);
        result.Items[0].检验员.Should().Be("Alice");
    }
}
