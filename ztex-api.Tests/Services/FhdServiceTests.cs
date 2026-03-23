using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class FhdServiceTests
{
    private static FhdService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new FhdService(db, null!);
    }

    [Fact]
    public async Task GetAsync_ReturnsHeaderAndLines()
    {
        var svc = Svc(out var db);
        var h = new 发货单 { 发货单号 = "FHD001", 客户简称 = "客A" };
        db.发货单s.Add(h);
        await db.SaveChangesAsync();
        db.发货单明细s.Add(new 发货单明细 { 发货单号 = "FHD001", 序号 = "1", 产品规格 = "L" });
        await db.SaveChangesAsync();

        var result = await svc.GetAsync(h.Id);

        result.Should().NotBeNull();
        result!.客户简称.Should().Be("客A");
        result.lines.Should().HaveCount(1);
    }

    [Fact]
    public async Task GetAsync_Unknown_ReturnsNull()
    {
        var svc = Svc(out _);
        (await svc.GetAsync(99999)).Should().BeNull();
    }

    [Fact]
    public async Task ListAsync_FiltersSearch()
    {
        var svc = Svc(out var db);
        db.发货单s.AddRange(
            new 发货单 { 发货单号 = "FHD002", 客户简称 = "Alpha" },
            new 发货单 { 发货单号 = "FHD003", 客户简称 = "Beta" });
        await db.SaveChangesAsync();

        var result = await svc.ListAsync(1, 20, "Alpha");
        result.Total.Should().Be(1);
        result.Items[0].客户简称.Should().Be("Alpha");
    }

    [Fact]
    public async Task UpdateAsync_ChangesFields()
    {
        var svc = Svc(out var db);
        var h = new 发货单 { 发货单号 = "FHD004", 客户简称 = "Old" };
        db.发货单s.Add(h);
        await db.SaveChangesAsync();

        await svc.UpdateAsync(h.Id, new SaveFhdRequest { 客户简称 = "New", 客户名称 = "新客户" });
        var result = await svc.GetAsync(h.Id);

        result!.客户简称.Should().Be("New");
    }

    [Fact]
    public async Task UpdateAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.UpdateAsync(99999, new SaveFhdRequest());
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task DeleteAsync_RemovesRecord()
    {
        var svc = Svc(out var db);
        var h = new 发货单 { 发货单号 = "FHD005" };
        db.发货单s.Add(h);
        await db.SaveChangesAsync();

        await svc.DeleteAsync(h.Id);

        db.发货单s.Any(x => x.Id == h.Id).Should().BeFalse();
    }

    [Fact]
    public async Task DeleteAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.DeleteAsync(99999);
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }
}
