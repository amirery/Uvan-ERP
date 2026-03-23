using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class FhjhServiceTests
{
    private static FhjhService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new FhjhService(db, null!);
    }

    [Fact]
    public async Task GetAsync_ReturnsHeaderAndLines()
    {
        var svc = Svc(out var db);
        db.发货计划s.Add(new 发货计划 { 计划号 = "FHJH001", 买方简称 = "客A", 商品描述 = "毛毯" });
        await db.SaveChangesAsync();
        db.发货计划明细s.Add(new 发货计划明细
        {
            Fhjhuuid = Guid.NewGuid().ToString(), 计划号 = "FHJH001", 序号 = "1", 产品名称 = "格子毛毯"
        });
        await db.SaveChangesAsync();

        var result = await svc.GetAsync("FHJH001");

        result.Should().NotBeNull();
        result!.买方简称.Should().Be("客A");
        result.Lines.Should().HaveCount(1);
        result.Lines[0].产品名称.Should().Be("格子毛毯");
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
        db.发货计划s.AddRange(
            new 发货计划 { 计划号 = "FHJH002", 买方简称 = "Alpha客" },
            new 发货计划 { 计划号 = "FHJH003", 买方简称 = "Beta客" });
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, "Alpha", null);
        result.Total.Should().Be(1);
        result.Items[0].买方简称.Should().Be("Alpha客");
    }

    [Fact]
    public async Task GetListAsync_FiltersCompleted()
    {
        var svc = Svc(out var db);
        db.发货计划s.AddRange(
            new 发货计划 { 计划号 = "FHJH004", 完成 = true },
            new 发货计划 { 计划号 = "FHJH005", 完成 = false });
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, null, true);
        result.Total.Should().Be(1);
        result.Items[0].计划号.Should().Be("FHJH004");
    }

    [Fact]
    public async Task UpdateAsync_ReplacesLines()
    {
        var svc = Svc(out var db);
        db.发货计划s.Add(new 发货计划 { 计划号 = "FHJH006", 买方简称 = "旧客" });
        db.发货计划明细s.Add(new 发货计划明细
        {
            Fhjhuuid = Guid.NewGuid().ToString(), 计划号 = "FHJH006", 序号 = "1", 产品名称 = "旧品"
        });
        await db.SaveChangesAsync();

        var result = await svc.UpdateAsync("FHJH006", new SaveFhjhRequest(
            null, null, null, null, null, null, "新客", null, null, null, null, null, null,
            new List<SaveFhjhLineRequest> { new("1", null, null, "新品", null, null, null, null, null, null, null, null) }));

        result.买方简称.Should().Be("新客");
        result.Lines.Should().HaveCount(1);
        result.Lines[0].产品名称.Should().Be("新品");
    }

    [Fact]
    public async Task UpdateAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.UpdateAsync("NOTEXIST",
            new SaveFhjhRequest(null, null, null, null, null, null, null, null, null, null, null, null, null, new()));
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task DeleteAsync_RemovesAll()
    {
        var svc = Svc(out var db);
        db.发货计划s.Add(new 发货计划 { 计划号 = "FHJH007" });
        db.发货计划明细s.Add(new 发货计划明细
        {
            Fhjhuuid = Guid.NewGuid().ToString(), 计划号 = "FHJH007", 序号 = "1"
        });
        await db.SaveChangesAsync();

        await svc.DeleteAsync("FHJH007");

        (await svc.GetAsync("FHJH007")).Should().BeNull();
        db.发货计划明细s.Any(l => l.计划号 == "FHJH007").Should().BeFalse();
    }

    [Fact]
    public async Task DeleteAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.DeleteAsync("NOTEXIST");
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }
}
