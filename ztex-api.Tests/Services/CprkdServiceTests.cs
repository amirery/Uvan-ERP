using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class CprkdServiceTests
{
    private static CprkdService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new CprkdService(db, null!);
    }

    [Fact]
    public async Task GetAsync_ReturnsHeaderAndLines()
    {
        var svc = Svc(out var db);
        db.仓库成品入库单s.Add(new 仓库成品入库单 { 入库单号 = "CPRK001", 仓库名称 = "主仓", 订单号 = "ORD001" });
        await db.SaveChangesAsync();
        db.仓库成品入库单明细s.Add(new 仓库成品入库单明细
        {
            Rkuuid = Guid.NewGuid().ToString(), 入库单号 = "CPRK001", 序号 = "1", 产品名称 = "毛毯"
        });
        await db.SaveChangesAsync();

        var result = await svc.GetAsync("CPRK001");

        result.Should().NotBeNull();
        result!.仓库名称.Should().Be("主仓");
        result.Lines.Should().HaveCount(1);
        result.Lines[0].产品名称.Should().Be("毛毯");
    }

    [Fact]
    public async Task GetAsync_Unknown_ReturnsNull()
    {
        var svc = Svc(out _);
        (await svc.GetAsync("NOTEXIST")).Should().BeNull();
    }

    [Fact]
    public async Task GetListAsync_FiltersSearch()
    {
        var svc = Svc(out var db);
        db.仓库成品入库单s.AddRange(
            new 仓库成品入库单 { 入库单号 = "CPRK002", 品名简述 = "格子毛毯" },
            new 仓库成品入库单 { 入库单号 = "CPRK003", 品名简述 = "条纹枕套" });
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, "格子", null);
        result.Total.Should().Be(1);
        result.Items[0].品名简述.Should().Be("格子毛毯");
    }

    [Fact]
    public async Task GetListAsync_FiltersCompleted()
    {
        var svc = Svc(out var db);
        db.仓库成品入库单s.AddRange(
            new 仓库成品入库单 { 入库单号 = "CPRK004", 完成 = true },
            new 仓库成品入库单 { 入库单号 = "CPRK005", 完成 = false });
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, null, true);
        result.Total.Should().Be(1);
        result.Items[0].入库单号.Should().Be("CPRK004");
    }

    [Fact]
    public async Task UpdateAsync_ReplacesLines()
    {
        var svc = Svc(out var db);
        db.仓库成品入库单s.Add(new 仓库成品入库单 { 入库单号 = "CPRK006", 仓库名称 = "旧仓" });
        db.仓库成品入库单明细s.Add(new 仓库成品入库单明细
        {
            Rkuuid = Guid.NewGuid().ToString(), 入库单号 = "CPRK006", 序号 = "1", 产品名称 = "旧品"
        });
        await db.SaveChangesAsync();

        var result = await svc.UpdateAsync("CPRK006", new SaveCprkdRequest(
            null, null, null, null, null, "新仓", null, null, null, null,
            new List<SaveCprkdLineRequest> { new("1", null, null, "新品", null, null, null, null, null, null, null, null) }));

        result.仓库名称.Should().Be("新仓");
        result.Lines.Should().HaveCount(1);
        result.Lines[0].产品名称.Should().Be("新品");
    }

    [Fact]
    public async Task UpdateAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.UpdateAsync("NOTEXIST",
            new SaveCprkdRequest(null, null, null, null, null, null, null, null, null, null, new()));
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task DeleteAsync_RemovesAll()
    {
        var svc = Svc(out var db);
        db.仓库成品入库单s.Add(new 仓库成品入库单 { 入库单号 = "CPRK007" });
        db.仓库成品入库单明细s.Add(new 仓库成品入库单明细
        {
            Rkuuid = Guid.NewGuid().ToString(), 入库单号 = "CPRK007", 序号 = "1"
        });
        await db.SaveChangesAsync();

        await svc.DeleteAsync("CPRK007");

        (await svc.GetAsync("CPRK007")).Should().BeNull();
        db.仓库成品入库单明细s.Any(l => l.入库单号 == "CPRK007").Should().BeFalse();
    }

    [Fact]
    public async Task DeleteAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.DeleteAsync("NOTEXIST");
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }
}
