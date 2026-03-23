using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class WfjgdServiceTests
{
    private static WfjgdService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new WfjgdService(db, null!);
    }

    [Fact]
    public async Task GetAsync_ReturnsHeaderAndLines()
    {
        var svc = Svc(out var db);
        db.外发加工单s.Add(new 外发加工单 { 加工单号 = "WFJG001", 加工单位简称 = "厂A", 订单号 = "ORD001" });
        await db.SaveChangesAsync();
        db.外发加工单明细s.Add(new 外发加工单明细 { 加工单号 = "WFJG001", 序号 = "1", 产品名称 = "布料" });
        await db.SaveChangesAsync();

        var result = await svc.GetAsync("WFJG001");

        result.Should().NotBeNull();
        result!.加工单位简称.Should().Be("厂A");
        result.Lines.Should().HaveCount(1);
        result.Lines[0].产品名称.Should().Be("布料");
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
        db.外发加工单s.AddRange(
            new 外发加工单 { 加工单号 = "WFJG002", 加工单位简称 = "Alpha厂" },
            new 外发加工单 { 加工单号 = "WFJG003", 加工单位简称 = "Beta厂" });
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, "Alpha", null);
        result.Total.Should().Be(1);
        result.Items[0].加工单位简称.Should().Be("Alpha厂");
    }

    [Fact]
    public async Task GetListAsync_FiltersCompleted()
    {
        var svc = Svc(out var db);
        db.外发加工单s.AddRange(
            new 外发加工单 { 加工单号 = "WFJG004", 完成 = true },
            new 外发加工单 { 加工单号 = "WFJG005", 完成 = false });
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, null, true);
        result.Total.Should().Be(1);
        result.Items[0].加工单号.Should().Be("WFJG004");
    }

    [Fact]
    public async Task UpdateAsync_ReplacesLines()
    {
        var svc = Svc(out var db);
        db.外发加工单s.Add(new 外发加工单 { 加工单号 = "WFJG006", 加工单位简称 = "旧厂" });
        db.外发加工单明细s.Add(new 外发加工单明细 { 加工单号 = "WFJG006", 序号 = "1", 产品名称 = "旧品" });
        await db.SaveChangesAsync();

        var result = await svc.UpdateAsync("WFJG006", new SaveWfjgdRequest(
            null, null, null, null, null, null, null, null, null, null,
            new List<SaveWfjgdLineRequest> { new("1", null, "新品", null, null, null, null, null, null, null) }));

        result.加工单位简称.Should().BeNull();
        result.Lines.Should().HaveCount(1);
        result.Lines[0].产品名称.Should().Be("新品");
    }

    [Fact]
    public async Task UpdateAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.UpdateAsync("NOTEXIST",
            new SaveWfjgdRequest(null, null, null, null, null, null, null, null, null, null, new()));
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task DeleteAsync_RemovesAll()
    {
        var svc = Svc(out var db);
        db.外发加工单s.Add(new 外发加工单 { 加工单号 = "WFJG007" });
        db.外发加工单明细s.Add(new 外发加工单明细 { 加工单号 = "WFJG007", 序号 = "1" });
        await db.SaveChangesAsync();

        await svc.DeleteAsync("WFJG007");

        (await svc.GetAsync("WFJG007")).Should().BeNull();
        db.外发加工单明细s.Any(l => l.加工单号 == "WFJG007").Should().BeFalse();
    }

    [Fact]
    public async Task DeleteAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.DeleteAsync("NOTEXIST");
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }
}
