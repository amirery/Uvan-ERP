using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class CkServiceTests
{
    private static CkService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new CkService(db, null!);
    }

    [Fact]
    public async Task GetAsync_ReturnsHeaderAndLines()
    {
        var svc = Svc(out var db);
        db.出库单s.Add(new 出库单 { 出库单号 = "CKD001", 日期 = DateTime.Today, 工厂简称 = "厂B" });
        db.出库单明细s.Add(new 出库单明细 { 出库单号 = "CKD001", 序号 = "1", 产品名称 = "成品" });
        await db.SaveChangesAsync();

        var result = await svc.GetAsync("CKD001");

        result.Should().NotBeNull();
        result!.工厂简称.Should().Be("厂B");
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
        db.出库单s.AddRange(
            new 出库单 { 出库单号 = "CKD002", 订单号 = "ORD300" },
            new 出库单 { 出库单号 = "CKD003", 订单号 = "ORD400" });
        await db.SaveChangesAsync();

        var result = await svc.ListAsync(1, 20, "ORD300");
        result.Total.Should().Be(1);
        result.Items[0].出库单号.Should().Be("CKD002");
    }

    [Fact]
    public async Task UpdateAsync_ChangesFields()
    {
        var svc = Svc(out var db);
        db.出库单s.Add(new 出库单 { 出库单号 = "CKD004", 工厂简称 = "OldFactory" });
        await db.SaveChangesAsync();

        var req = new SaveCkRequest(DateTime.Today, "B仓", "B仓库", "成品", "NewFactory", null, null, null, "李四", null, null, new());
        var result = await svc.UpdateAsync("CKD004", req);

        result.Should().NotBeNull();
        result!.工厂简称.Should().Be("NewFactory");
    }

    [Fact]
    public async Task UpdateAsync_Unknown_ReturnsNull()
    {
        var svc = Svc(out _);
        var result = await svc.UpdateAsync("NOTEXIST", new SaveCkRequest(null, null, null, null, null, null, null, null, null, null, null, new()));
        result.Should().BeNull();
    }

    [Fact]
    public async Task DeleteAsync_RemovesAll()
    {
        var svc = Svc(out var db);
        db.出库单s.Add(new 出库单 { 出库单号 = "CKD005" });
        db.出库单明细s.Add(new 出库单明细 { 出库单号 = "CKD005", 序号 = "1" });
        await db.SaveChangesAsync();

        var result = await svc.DeleteAsync("CKD005");

        result.Should().BeTrue();
        db.出库单s.Any(x => x.出库单号 == "CKD005").Should().BeFalse();
        db.出库单明细s.Any(x => x.出库单号 == "CKD005").Should().BeFalse();
    }

    [Fact]
    public async Task DeleteAsync_Unknown_ReturnsFalse()
    {
        var svc = Svc(out _);
        (await svc.DeleteAsync("NOTEXIST")).Should().BeFalse();
    }
}
