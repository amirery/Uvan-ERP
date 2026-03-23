using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class BalanceServiceTests
{
    private static BalanceService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new BalanceService(db);
    }

    [Fact]
    public async Task ListAsync_ReturnsAll()
    {
        var svc = Svc(out var db);
        db.库存余额表s.AddRange(
            new 库存余额表 { 年月 = "202601", 产品编号 = "P001", 期末数量 = 100 },
            new 库存余额表 { 年月 = "202601", 产品编号 = "P002", 期末数量 = 200 });
        await db.SaveChangesAsync();

        var result = await svc.ListAsync(1, 20, null, null);

        result.Total.Should().Be(2);
    }

    [Fact]
    public async Task ListAsync_FiltersByYearMonth()
    {
        var svc = Svc(out var db);
        db.库存余额表s.AddRange(
            new 库存余额表 { 年月 = "202601", 产品编号 = "P003" },
            new 库存余额表 { 年月 = "202602", 产品编号 = "P003" });
        await db.SaveChangesAsync();

        var result = await svc.ListAsync(1, 20, null, "202601");

        result.Total.Should().Be(1);
        result.Items[0].年月.Should().Be("202601");
    }

    [Fact]
    public async Task ListAsync_FiltersBySearch()
    {
        var svc = Svc(out var db);
        db.库存余额表s.AddRange(
            new 库存余额表 { 年月 = "202601", 产品编号 = "CLOTH001" },
            new 库存余额表 { 年月 = "202601", 产品编号 = "YARN001" });
        await db.SaveChangesAsync();

        var result = await svc.ListAsync(1, 20, "CLOTH", null);

        result.Total.Should().Be(1);
        result.Items[0].产品编号.Should().Be("CLOTH001");
    }

    [Fact]
    public async Task ListAsync_EmptyDb_ReturnsZeroTotal()
    {
        var svc = Svc(out _);
        var result = await svc.ListAsync(1, 20, null, null);
        result.Total.Should().Be(0);
        result.Items.Should().BeEmpty();
    }

    [Fact]
    public async Task ListAsync_Pagination_ReturnsCorrectPage()
    {
        var svc = Svc(out var db);
        for (int i = 1; i <= 5; i++)
            db.库存余额表s.Add(new 库存余额表 { 年月 = "202601", 产品编号 = $"P{i:D3}" });
        await db.SaveChangesAsync();

        var page1 = await svc.ListAsync(1, 3, null, null);
        var page2 = await svc.ListAsync(2, 3, null, null);

        page1.Items.Should().HaveCount(3);
        page2.Items.Should().HaveCount(2);
        page1.Total.Should().Be(5);
    }
}
