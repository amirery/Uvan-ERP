using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class BankhzbServiceTests
{
    private static BankhzbService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new BankhzbService(db, null!);
    }

    [Fact]
    public async Task GetAsync_ReturnsHeaderAndLines()
    {
        var svc = Svc(out var db);
        db.银行账主表s.Add(new 银行账主表 { 对账单号 = "DZD001", 公司 = "公司A", 年月 = "2024-01" });
        await db.SaveChangesAsync();
        db.银行账明细s.Add(new 银行账明细 { 对账单号 = "DZD001", 序号 = "1", 事项摘要 = "工资" });
        await db.SaveChangesAsync();

        var result = await svc.GetAsync("DZD001");

        result.Should().NotBeNull();
        result!.公司.Should().Be("公司A");
        result.Lines.Should().HaveCount(1);
        result.Lines[0].事项摘要.Should().Be("工资");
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
        db.银行账主表s.AddRange(
            new 银行账主表 { 对账单号 = "DZD002", 公司 = "Alpha公司" },
            new 银行账主表 { 对账单号 = "DZD003", 公司 = "Beta公司" });
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, "Alpha");
        result.Total.Should().Be(1);
        result.Items[0].公司.Should().Be("Alpha公司");
    }

    [Fact]
    public async Task UpdateAsync_ReplacesLines()
    {
        var svc = Svc(out var db);
        db.银行账主表s.Add(new 银行账主表 { 对账单号 = "DZD004", 公司 = "旧公司" });
        db.银行账明细s.Add(new 银行账明细 { 对账单号 = "DZD004", 序号 = "1", 事项摘要 = "旧事项" });
        await db.SaveChangesAsync();

        var result = await svc.UpdateAsync("DZD004", new SaveBankhzbRequest(
            null, null, "新公司", null, null,
            new List<SaveBankhzbLineRequest> { new("1", null, null, "新事项", 1000, null, null) }));

        result.公司.Should().Be("新公司");
        result.Lines.Should().HaveCount(1);
        result.Lines[0].事项摘要.Should().Be("新事项");
    }

    [Fact]
    public async Task UpdateAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.UpdateAsync("NOTEXIST",
            new SaveBankhzbRequest(null, null, null, null, null, new()));
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task DeleteAsync_RemovesAll()
    {
        var svc = Svc(out var db);
        db.银行账主表s.Add(new 银行账主表 { 对账单号 = "DZD005" });
        db.银行账明细s.Add(new 银行账明细 { 对账单号 = "DZD005", 序号 = "1" });
        await db.SaveChangesAsync();

        await svc.DeleteAsync("DZD005");

        (await svc.GetAsync("DZD005")).Should().BeNull();
        db.银行账明细s.Any(l => l.对账单号 == "DZD005").Should().BeFalse();
    }

    [Fact]
    public async Task DeleteAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.DeleteAsync("NOTEXIST");
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }
}
