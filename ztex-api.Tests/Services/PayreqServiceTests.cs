using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class PayreqServiceTests
{
    private static PayreqService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new PayreqService(db, null!);
    }

    [Fact]
    public async Task GetAsync_ReturnsRecord()
    {
        var svc = Svc(out var db);
        db.付款申请单s.Add(new 付款申请单 { 申请单号 = "FKS001", 款项内容 = "材料费", 收款单位 = "供应商A", 金额 = 8000 });
        await db.SaveChangesAsync();

        var result = await svc.GetAsync("FKS001");

        result.Should().NotBeNull();
        result!.款项内容.Should().Be("材料费");
        result.金额.Should().Be(8000);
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
        db.付款申请单s.AddRange(
            new 付款申请单 { 申请单号 = "FKS002", 款项内容 = "运费", 收款单位 = "Alpha物流" },
            new 付款申请单 { 申请单号 = "FKS003", 款项内容 = "材料", 收款单位 = "Beta供应" });
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, "Alpha", null);
        result.Total.Should().Be(1);
        result.Items[0].收款单位.Should().Be("Alpha物流");
    }

    [Fact]
    public async Task GetListAsync_FiltersByPaid()
    {
        var svc = Svc(out var db);
        db.付款申请单s.AddRange(
            new 付款申请单 { 申请单号 = "FKS004", 款项内容 = "X", 是否已付 = true },
            new 付款申请单 { 申请单号 = "FKS005", 款项内容 = "Y", 是否已付 = false });
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, null, true);
        result.Total.Should().Be(1);
        result.Items[0].申请单号.Should().Be("FKS004");
    }

    [Fact]
    public async Task UpdateAsync_ChangesFields()
    {
        var svc = Svc(out var db);
        db.付款申请单s.Add(new 付款申请单 { 申请单号 = "FKS006", 款项内容 = "Old", 金额 = 100 });
        await db.SaveChangesAsync();

        var req = new SavePayreqRequest(DateTime.Today, null, "New", null, 200, null, null, null, null, null, null, null, null, null, null, null, null, null, null);
        var result = await svc.UpdateAsync("FKS006", req);

        result.款项内容.Should().Be("New");
        result.金额.Should().Be(200);
    }

    [Fact]
    public async Task UpdateAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.UpdateAsync("NOTEXIST", new SavePayreqRequest(null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null));
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task DeleteAsync_RemovesRecord()
    {
        var svc = Svc(out var db);
        db.付款申请单s.Add(new 付款申请单 { 申请单号 = "FKS007", 款项内容 = "X" });
        await db.SaveChangesAsync();

        await svc.DeleteAsync("FKS007");

        db.付款申请单s.Any(x => x.申请单号 == "FKS007").Should().BeFalse();
    }

    [Fact]
    public async Task DeleteAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.DeleteAsync("NOTEXIST");
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }
}
