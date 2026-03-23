using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class RkServiceTests
{
    private static RkService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new RkService(db, null!);
    }

    [Fact]
    public async Task GetAsync_ReturnsHeaderAndLines()
    {
        var svc = Svc(out var db);
        db.入库单s.Add(new 入库单 { 入库单号 = "RKD001", 日期 = DateTime.Today, 工厂简称 = "厂A" });
        db.入库单明细s.Add(new 入库单明细 { 入库单号 = "RKD001", 序号 = "1", 产品名称 = "布料", 工厂简称 = "" });
        await db.SaveChangesAsync();

        var result = await svc.GetAsync("RKD001");

        result.Should().NotBeNull();
        result!.工厂简称.Should().Be("厂A");
        result.Lines.Should().HaveCount(1);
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
        var svc = Svc(out var db);
        db.入库单s.AddRange(
            new 入库单 { 入库单号 = "RKD002", 订单号 = "ORD100" },
            new 入库单 { 入库单号 = "RKD003", 订单号 = "ORD200" });
        await db.SaveChangesAsync();

        var result = await svc.ListAsync(1, 20, "ORD100");
        result.Total.Should().Be(1);
        result.Items[0].入库单号.Should().Be("RKD002");
    }

    [Fact]
    public async Task UpdateAsync_ChangesFields()
    {
        var svc = Svc(out var db);
        db.入库单s.Add(new 入库单 { 入库单号 = "RKD004", 工厂简称 = "OldFactory" });
        await db.SaveChangesAsync();

        var req = new SaveRkRequest(DateTime.Today, "A仓", "A仓库", "成品", "NewFactory", null, null, null, "张三", null, new List<SaveRkLineRequest>());
        var result = await svc.UpdateAsync("RKD004", req);

        result.Should().NotBeNull();
        result!.工厂简称.Should().Be("NewFactory");
    }

    [Fact]
    public async Task UpdateAsync_Unknown_ReturnsNull()
    {
        var svc = Svc(out _);
        var req = new SaveRkRequest(null, null, null, null, null, null, null, null, null, null, new());
        var result = await svc.UpdateAsync("NOTEXIST", req);
        result.Should().BeNull();
    }

    [Fact]
    public async Task DeleteAsync_RemovesHeaderAndLines()
    {
        var svc = Svc(out var db);
        db.入库单s.Add(new 入库单 { 入库单号 = "RKD005" });
        db.入库单明细s.Add(new 入库单明细 { 入库单号 = "RKD005", 序号 = "1", 工厂简称 = "" });
        await db.SaveChangesAsync();

        var result = await svc.DeleteAsync("RKD005");

        result.Should().BeTrue();
        db.入库单s.Any(x => x.入库单号 == "RKD005").Should().BeFalse();
        db.入库单明细s.Any(x => x.入库单号 == "RKD005").Should().BeFalse();
    }

    [Fact]
    public async Task DeleteAsync_Unknown_ReturnsFalse()
    {
        var svc = Svc(out _);
        var result = await svc.DeleteAsync("NOTEXIST");
        result.Should().BeFalse();
    }
}
