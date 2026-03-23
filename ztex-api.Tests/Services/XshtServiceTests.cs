using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class XshtServiceTests
{
    private static XshtService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new XshtService(db, null!);
    }

    [Fact]
    public async Task GetAsync_ReturnsHeaderAndLines()
    {
        var svc = Svc(out var db);
        db.销售合同s.Add(new 销售合同 { 合同号 = "XSH20260001", 日期 = DateTime.Today, 买方简称 = "客A" });
        db.销售合同明细s.Add(new 销售合同明细 { 合同号 = "XSH20260001", 序号 = "1", 产品名称 = "布料", 数量 = 100, 单价 = 5, 金额 = 500 });
        await db.SaveChangesAsync();

        var result = await svc.GetAsync("XSH20260001");

        result.Should().NotBeNull();
        result!.买方简称.Should().Be("客A");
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
        db.销售合同s.AddRange(
            new 销售合同 { 合同号 = "XSH001", 买方简称 = "Alpha" },
            new 销售合同 { 合同号 = "XSH002", 买方简称 = "Beta" });
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, "Alpha", null);
        result.Total.Should().Be(1);
        result.Items[0].买方简称.Should().Be("Alpha");
    }

    [Fact]
    public async Task GetListAsync_FiltersCompleted()
    {
        var svc = Svc(out var db);
        db.销售合同s.AddRange(
            new 销售合同 { 合同号 = "XSH003", 完成 = false },
            new 销售合同 { 合同号 = "XSH004", 完成 = true });
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, null, true);
        result.Total.Should().Be(1);
        result.Items[0].合同号.Should().Be("XSH004");
    }

    [Fact]
    public async Task UpdateAsync_UpdatesTotals()
    {
        var svc = Svc(out var db);
        db.销售合同s.Add(new 销售合同 { 合同号 = "XSH005", 买方简称 = "OldName" });
        await db.SaveChangesAsync();

        var req = new SaveXshtRequest(DateTime.Today, null, "NewName", null, null, null, null, null, null, null, null, null, null, null, null, null,
            new List<SaveXshtLineRequest> {
                new(null, null, "产品X", null, null, 50, null, 10, 500, null, null)
            });
        var result = await svc.UpdateAsync("XSH005", req);

        result.买方简称.Should().Be("NewName");
        result.合计金额.Should().Be(500);
        result.Lines.Should().HaveCount(1);
    }

    [Fact]
    public async Task UpdateAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var req = new SaveXshtRequest(null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, new());
        var act = async () => await svc.UpdateAsync("NOTEXIST", req);
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task DeleteAsync_RemovesAll()
    {
        var svc = Svc(out var db);
        db.销售合同s.Add(new 销售合同 { 合同号 = "XSH006" });
        db.销售合同明细s.Add(new 销售合同明细 { 合同号 = "XSH006", 序号 = "1" });
        await db.SaveChangesAsync();

        await svc.DeleteAsync("XSH006");

        db.销售合同s.Any(x => x.合同号 == "XSH006").Should().BeFalse();
        db.销售合同明细s.Any(x => x.合同号 == "XSH006").Should().BeFalse();
    }

    [Fact]
    public async Task DeleteAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.DeleteAsync("NOTEXIST");
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }
}
