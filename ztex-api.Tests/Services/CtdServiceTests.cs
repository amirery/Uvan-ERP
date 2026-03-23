using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class CtdServiceTests
{
    private static CtdService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new CtdService(db, null!);
    }

    [Fact]
    public async Task GetAsync_ReturnsHeaderAndLines()
    {
        var svc = Svc(out var db);
        db.生产传递单s.Add(new 生产传递单 { 生产传递单号 = "CTD001", 产品名称 = "外套" });
        db.生产传递单明细s.Add(new 生产传递单明细 { 生产传递单号 = "CTD001", 序号 = "1", 产品编号 = "P001" });
        await db.SaveChangesAsync();

        var result = await svc.GetAsync("CTD001");

        result.Should().NotBeNull();
        result!.产品名称.Should().Be("外套");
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
        db.生产传递单s.AddRange(
            new 生产传递单 { 生产传递单号 = "CTD002", 订单号 = "ORD-A" },
            new 生产传递单 { 生产传递单号 = "CTD003", 订单号 = "ORD-B" });
        await db.SaveChangesAsync();

        var result = await svc.ListAsync(1, 20, "ORD-A");
        result.Total.Should().Be(1);
        result.Items[0].生产传递单号.Should().Be("CTD002");
    }

    [Fact]
    public async Task UpdateAsync_ChangesFields()
    {
        var svc = Svc(out var db);
        db.生产传递单s.Add(new 生产传递单 { 生产传递单号 = "CTD004", 产品名称 = "旧产品" });
        await db.SaveChangesAsync();

        var req = new SaveCtdRequest(DateTime.Today, null, null, "新产品", null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, new());
        var result = await svc.UpdateAsync("CTD004", req);

        result.Should().NotBeNull();
        result!.产品名称.Should().Be("新产品");
    }

    [Fact]
    public async Task UpdateAsync_Unknown_ReturnsNull()
    {
        var svc = Svc(out _);
        var result = await svc.UpdateAsync("NOTEXIST", new SaveCtdRequest(null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, new()));
        result.Should().BeNull();
    }

    [Fact]
    public async Task DeleteAsync_RemovesAll()
    {
        var svc = Svc(out var db);
        db.生产传递单s.Add(new 生产传递单 { 生产传递单号 = "CTD005" });
        db.生产传递单明细s.Add(new 生产传递单明细 { 生产传递单号 = "CTD005", 序号 = "1", 产品编号 = "P" });
        await db.SaveChangesAsync();

        (await svc.DeleteAsync("CTD005")).Should().BeTrue();
        db.生产传递单s.Any(x => x.生产传递单号 == "CTD005").Should().BeFalse();
        db.生产传递单明细s.Any(x => x.生产传递单号 == "CTD005").Should().BeFalse();
    }

    [Fact]
    public async Task DeleteAsync_Unknown_ReturnsFalse()
    {
        var svc = Svc(out _);
        (await svc.DeleteAsync("NOTEXIST")).Should().BeFalse();
    }
}
