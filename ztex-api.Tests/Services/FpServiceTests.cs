using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class FpServiceTests
{
    private static FpService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new FpService(db, null!);
    }

    [Fact]
    public async Task GetAsync_ReturnsRecord()
    {
        var svc = Svc(out var db);
        db.发票记录s.Add(new 发票记录 { 流水号 = "FPJ001", 发票号码 = "INV-001", 客户简称 = "客A", 发票金额 = 5000 });
        await db.SaveChangesAsync();

        var result = await svc.GetAsync("FPJ001");

        result.Should().NotBeNull();
        result!.客户简称.Should().Be("客A");
        result.发票金额.Should().Be(5000);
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
        db.发票记录s.AddRange(
            new 发票记录 { 流水号 = "FPJ002", 发票号码 = "INV-002", 客户简称 = "Alpha" },
            new 发票记录 { 流水号 = "FPJ003", 发票号码 = "INV-003", 客户简称 = "Beta" });
        await db.SaveChangesAsync();

        var result = await svc.ListAsync(1, 20, "Alpha");
        result.Total.Should().Be(1);
        result.Items[0].客户简称.Should().Be("Alpha");
    }

    [Fact]
    public async Task UpdateAsync_ChangesFields()
    {
        var svc = Svc(out var db);
        db.发票记录s.Add(new 发票记录 { 流水号 = "FPJ004", 发票号码 = "INV-004", 发票金额 = 1000 });
        await db.SaveChangesAsync();

        await svc.UpdateAsync("FPJ004", new SaveFpRequest { 发票号码 = "INV-004B", 发票金额 = 2000 });
        var result = await svc.GetAsync("FPJ004");

        result!.发票号码.Should().Be("INV-004B");
        result.发票金额.Should().Be(2000);
    }

    [Fact]
    public async Task UpdateAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.UpdateAsync("NOTEXIST", new SaveFpRequest { 发票号码 = "X" });
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task DeleteAsync_RemovesRecord()
    {
        var svc = Svc(out var db);
        db.发票记录s.Add(new 发票记录 { 流水号 = "FPJ005", 发票号码 = "INV-005" });
        await db.SaveChangesAsync();

        await svc.DeleteAsync("FPJ005");

        db.发票记录s.Any(x => x.流水号 == "FPJ005").Should().BeFalse();
    }

    [Fact]
    public async Task DeleteAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.DeleteAsync("NOTEXIST");
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }
}
