using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class KpServiceTests
{
    private static KpService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new KpService(db, null!);
    }

    [Fact]
    public async Task GetAsync_ReturnsRecord()
    {
        var svc = Svc(out var db);
        db.开票记录s.Add(new 开票记录 { 单据编号 = "KPJ001", 结算单位 = "客A", 开票金额 = 10000 });
        await db.SaveChangesAsync();

        var result = await svc.GetAsync("KPJ001");

        result.Should().NotBeNull();
        result!.结算单位.Should().Be("客A");
        result.开票金额.Should().Be(10000);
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
        db.开票记录s.AddRange(
            new 开票记录 { 单据编号 = "KPJ002", 结算单位 = "Alpha" },
            new 开票记录 { 单据编号 = "KPJ003", 结算单位 = "Beta" });
        await db.SaveChangesAsync();

        var result = await svc.ListAsync(1, 20, "Alpha");
        result.Total.Should().Be(1);
        result.Items[0].结算单位.Should().Be("Alpha");
    }

    [Fact]
    public async Task UpdateAsync_ChangesFields()
    {
        var svc = Svc(out var db);
        db.开票记录s.Add(new 开票记录 { 单据编号 = "KPJ004", 结算单位 = "Old", 开票金额 = 1000 });
        await db.SaveChangesAsync();

        await svc.UpdateAsync("KPJ004", new SaveKpRequest { 结算单位 = "New", 开票金额 = 2000 });
        var result = await svc.GetAsync("KPJ004");

        result!.结算单位.Should().Be("New");
        result.开票金额.Should().Be(2000);
    }

    [Fact]
    public async Task UpdateAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.UpdateAsync("NOTEXIST", new SaveKpRequest());
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task DeleteAsync_RemovesRecord()
    {
        var svc = Svc(out var db);
        db.开票记录s.Add(new 开票记录 { 单据编号 = "KPJ005" });
        await db.SaveChangesAsync();

        await svc.DeleteAsync("KPJ005");

        db.开票记录s.Any(x => x.单据编号 == "KPJ005").Should().BeFalse();
    }

    [Fact]
    public async Task DeleteAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.DeleteAsync("NOTEXIST");
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }
}
