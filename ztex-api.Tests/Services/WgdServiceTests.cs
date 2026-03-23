using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class WgdServiceTests
{
    private static WgdService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new WgdService(db, null!);
    }

    [Fact]
    public async Task GetAsync_ReturnsHeaderAndLines()
    {
        var svc = Svc(out var db);
        db.完工单s.Add(new 完工单 { 完工单号 = "WGD001", 业务员名称 = "张三" });
        db.完工单明细s.Add(new 完工单明细 { 完工单号 = "WGD001", 序号 = "1", 工序 = "裁剪" });
        await db.SaveChangesAsync();

        var result = await svc.GetAsync("WGD001");

        result.Should().NotBeNull();
        result!.业务员名称.Should().Be("张三");
        result.Lines.Should().HaveCount(1);
        result.Lines[0].工序.Should().Be("裁剪");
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
        db.完工单s.AddRange(
            new 完工单 { 完工单号 = "WGD002", 业务员名称 = "Alice" },
            new 完工单 { 完工单号 = "WGD003", 业务员名称 = "Bob" });
        await db.SaveChangesAsync();

        var result = await svc.ListAsync(1, 20, "Alice");
        result.Total.Should().Be(1);
        result.Items[0].完工单号.Should().Be("WGD002");
    }

    [Fact]
    public async Task UpdateAsync_ChangesFields()
    {
        var svc = Svc(out var db);
        db.完工单s.Add(new 完工单 { 完工单号 = "WGD004", 业务员名称 = "OldSales" });
        await db.SaveChangesAsync();

        var req = new SaveWgdRequest(DateTime.Today, "NewSales", "销售部", new());
        var result = await svc.UpdateAsync("WGD004", req);

        result.Should().NotBeNull();
        result!.业务员名称.Should().Be("NewSales");
    }

    [Fact]
    public async Task UpdateAsync_Unknown_ReturnsNull()
    {
        var svc = Svc(out _);
        var result = await svc.UpdateAsync("NOTEXIST", new SaveWgdRequest(null, null, null, new()));
        result.Should().BeNull();
    }

    [Fact]
    public async Task DeleteAsync_RemovesAll()
    {
        var svc = Svc(out var db);
        db.完工单s.Add(new 完工单 { 完工单号 = "WGD005" });
        db.完工单明细s.Add(new 完工单明细 { 完工单号 = "WGD005", 序号 = "1" });
        await db.SaveChangesAsync();

        (await svc.DeleteAsync("WGD005")).Should().BeTrue();
        db.完工单s.Any(x => x.完工单号 == "WGD005").Should().BeFalse();
        db.完工单明细s.Any(x => x.完工单号 == "WGD005").Should().BeFalse();
    }

    [Fact]
    public async Task DeleteAsync_Unknown_ReturnsFalse()
    {
        var svc = Svc(out _);
        (await svc.DeleteAsync("NOTEXIST")).Should().BeFalse();
    }
}
