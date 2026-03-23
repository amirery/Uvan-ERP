using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class PayrecServiceTests
{
    private static PayrecService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new PayrecService(db, null!);
    }

    [Fact]
    public async Task GetAsync_ReturnsRecord()
    {
        var svc = Svc(out var db);
        db.付款记录s.Add(new 付款记录 { 付款编号 = "FKJ001", 账目类别 = "采购付款", 结算单位 = "供应商A", 金额 = 5000 });
        await db.SaveChangesAsync();

        var result = await svc.GetAsync("FKJ001");

        result.Should().NotBeNull();
        result!.结算单位.Should().Be("供应商A");
        result.金额.Should().Be(5000);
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
        db.付款记录s.AddRange(
            new 付款记录 { 付款编号 = "FKJ002", 账目类别 = "采购", 结算单位 = "Alpha" },
            new 付款记录 { 付款编号 = "FKJ003", 账目类别 = "采购", 结算单位 = "Beta" });
        await db.SaveChangesAsync();

        var result = await svc.ListAsync(1, 20, "Alpha");
        result.Total.Should().Be(1);
        result.Items[0].结算单位.Should().Be("Alpha");
    }

    [Fact]
    public async Task UpdateAsync_ChangesFields()
    {
        var svc = Svc(out var db);
        db.付款记录s.Add(new 付款记录 { 付款编号 = "FKJ004", 账目类别 = "采购", 金额 = 1000 });
        await db.SaveChangesAsync();

        await svc.UpdateAsync("FKJ004", new SavePayrecRequest { 账目类别 = "费用", 金额 = 2000 });
        var result = await svc.GetAsync("FKJ004");

        result!.账目类别.Should().Be("费用");
        result.金额.Should().Be(2000);
    }

    [Fact]
    public async Task UpdateAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.UpdateAsync("NOTEXIST", new SavePayrecRequest { 账目类别 = "X" });
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task DeleteAsync_RemovesRecord()
    {
        var svc = Svc(out var db);
        db.付款记录s.Add(new 付款记录 { 付款编号 = "FKJ005", 账目类别 = "采购" });
        await db.SaveChangesAsync();

        await svc.DeleteAsync("FKJ005");

        db.付款记录s.Any(x => x.付款编号 == "FKJ005").Should().BeFalse();
    }

    [Fact]
    public async Task DeleteAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.DeleteAsync("NOTEXIST");
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }
}
