using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class XjdServiceTests
{
    private static XjdService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new XjdService(db, null!);
    }

    [Fact]
    public async Task GetAsync_ReturnsHeaderAndLines()
    {
        var svc = Svc(out var db);
        db.客户询价单s.Add(new 客户询价单 { 询价单号 = "XJD001", 客户简称 = "客A" });
        db.客户询价单明细s.Add(new 客户询价单明细 { 询价单号 = "XJD001", 序号 = "1", 产品名称 = "产品X" });
        await db.SaveChangesAsync();

        var result = await svc.GetAsync("XJD001");

        result.Should().NotBeNull();
        result!.客户简称.Should().Be("客A");
        result.Lines.Should().HaveCount(1);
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
        db.客户询价单s.AddRange(
            new 客户询价单 { 询价单号 = "XJD002", 客户简称 = "Alpha" },
            new 客户询价单 { 询价单号 = "XJD003", 客户简称 = "Beta" });
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, "Alpha", null, null);
        result.Total.Should().Be(1);
        result.Items[0].客户简称.Should().Be("Alpha");
    }

    [Fact]
    public async Task UpdateAsync_ReplacesLines()
    {
        var svc = Svc(out var db);
        db.客户询价单s.Add(new 客户询价单 { 询价单号 = "XJD004", 客户简称 = "Old" });
        db.客户询价单明细s.Add(new 客户询价单明细 { 询价单号 = "XJD004", 序号 = "1", 产品名称 = "OldProduct" });
        await db.SaveChangesAsync();

        var req = new SaveXjdRequest(DateTime.Today, null, "New", null, null, null, null, null, null,
            new List<SaveXjdLineRequest> { new(null, null, "NewProduct", null, 10, null, 5, null, null, null, null) });
        var result = await svc.UpdateAsync("XJD004", req);

        result.客户简称.Should().Be("New");
        result.Lines.Should().HaveCount(1);
        result.Lines[0].产品名称.Should().Be("NewProduct");
    }

    [Fact]
    public async Task UpdateAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.UpdateAsync("NOTEXIST", new SaveXjdRequest(null, null, null, null, null, null, null, null, null, new()));
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task DeleteAsync_RemovesAll()
    {
        var svc = Svc(out var db);
        db.客户询价单s.Add(new 客户询价单 { 询价单号 = "XJD005" });
        db.客户询价单明细s.Add(new 客户询价单明细 { 询价单号 = "XJD005", 序号 = "1" });
        await db.SaveChangesAsync();

        await svc.DeleteAsync("XJD005");

        db.客户询价单s.Any(x => x.询价单号 == "XJD005").Should().BeFalse();
        db.客户询价单明细s.Any(x => x.询价单号 == "XJD005").Should().BeFalse();
    }

    [Fact]
    public async Task DeleteAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.DeleteAsync("NOTEXIST");
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }
}
