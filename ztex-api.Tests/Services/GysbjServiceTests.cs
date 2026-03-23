using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class GysbjServiceTests
{
    private static GysbjService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new GysbjService(db, null!);
    }

    [Fact]
    public async Task GetAsync_ReturnsHeaderAndLines()
    {
        var svc = Svc(out var db);
        db.供应商报价表s.Add(new 供应商报价表 { 报价表号 = "GYS001", 品名简述 = "面料" });
        db.供应商报价表明细s.Add(new 供应商报价表明细 { 报价表号 = "GYS001", 序号 = "1", 产品名称 = "棉布" });
        await db.SaveChangesAsync();

        var result = await svc.GetAsync("GYS001");

        result.Should().NotBeNull();
        result!.品名简述.Should().Be("面料");
        result.Lines.Should().HaveCount(1);
        result.Lines[0].产品名称.Should().Be("棉布");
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
        db.供应商报价表s.AddRange(
            new 供应商报价表 { 报价表号 = "GYS002", 品名简述 = "棉纱" },
            new 供应商报价表 { 报价表号 = "GYS003", 品名简述 = "涤纶" });
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, "棉纱", null);
        result.Total.Should().Be(1);
        result.Items[0].品名简述.Should().Be("棉纱");
    }

    [Fact]
    public async Task UpdateAsync_ReplacesLines()
    {
        var svc = Svc(out var db);
        db.供应商报价表s.Add(new 供应商报价表 { 报价表号 = "GYS004", 品名简述 = "Old" });
        db.供应商报价表明细s.Add(new 供应商报价表明细 { 报价表号 = "GYS004", 序号 = "1" });
        await db.SaveChangesAsync();

        var req = new SaveGysbjRequest(DateTime.Today, "New", null, null, null, null,
            new List<SaveGysbjLineRequest> { new(null, null, null, "厂A", null, "P001", "新品", null, null, null, null, 10.5, null, null) });
        var result = await svc.UpdateAsync("GYS004", req);

        result.品名简述.Should().Be("New");
        result.Lines.Should().HaveCount(1);
    }

    [Fact]
    public async Task UpdateAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.UpdateAsync("NOTEXIST", new SaveGysbjRequest(null, null, null, null, null, null, new()));
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task DeleteAsync_RemovesAll()
    {
        var svc = Svc(out var db);
        db.供应商报价表s.Add(new 供应商报价表 { 报价表号 = "GYS005" });
        db.供应商报价表明细s.Add(new 供应商报价表明细 { 报价表号 = "GYS005", 序号 = "1" });
        await db.SaveChangesAsync();

        await svc.DeleteAsync("GYS005");

        db.供应商报价表s.Any(x => x.报价表号 == "GYS005").Should().BeFalse();
        db.供应商报价表明细s.Any(x => x.报价表号 == "GYS005").Should().BeFalse();
    }

    [Fact]
    public async Task DeleteAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.DeleteAsync("NOTEXIST");
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }
}
