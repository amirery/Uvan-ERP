using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class CgjghtServiceTests
{
    private static CgjghtService CreateService(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new CgjghtService(db, null!);
    }

    // ── GetAsync ─────────────────────────────────────────────────────────────

    [Fact]
    public async Task GetAsync_ReturnsHeaderAndLines()
    {
        var svc = CreateService(out var db);
        db.购销合同s.Add(new 购销合同
        {
            合同编号 = "CGJ001",
            签订时间 = new DateTime(2026, 2, 5),
            客户简称 = "TestCo",
            币别 = "CNY",
        });
        db.购销合同明细s.AddRange(
            new 购销合同明细 { 合同编号 = "CGJ001", 序号 = "1", 产品名称 = "产品X" },
            new 购销合同明细 { 合同编号 = "CGJ001", 序号 = "2", 产品名称 = "产品Y" }
        );
        await db.SaveChangesAsync();

        var result = await svc.GetAsync("CGJ001");

        result.Should().NotBeNull();
        result!.合同编号.Should().Be("CGJ001");
        result.客户简称.Should().Be("TestCo");
        result.Lines.Should().HaveCount(2);
        result.Lines.Select(l => l.产品名称).Should().BeEquivalentTo(new[] { "产品X", "产品Y" });
    }

    [Fact]
    public async Task GetAsync_Unknown_ReturnsNull()
    {
        var svc = CreateService(out _);

        var result = await svc.GetAsync("NONEXISTENT");

        result.Should().BeNull();
    }

    // ── GetListAsync ──────────────────────────────────────────────────────────

    [Fact]
    public async Task GetListAsync_FiltersSearch()
    {
        var svc = CreateService(out var db);
        db.购销合同s.AddRange(
            new 购销合同 { 合同编号 = "CGJ001", 客户简称 = "Alpha Corp" },
            new 购销合同 { 合同编号 = "CGJ002", 客户简称 = "Beta Ltd" }
        );
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, "Alpha", null);

        result.Total.Should().Be(1);
        result.Items.Should().ContainSingle(x => x.客户简称 == "Alpha Corp");
    }

    [Fact]
    public async Task GetListAsync_FiltersApproved()
    {
        var svc = CreateService(out var db);
        db.购销合同s.AddRange(
            new 购销合同 { 合同编号 = "CGJ001", 客户简称 = "Pending", 审批ok = false },
            new 购销合同 { 合同编号 = "CGJ002", 客户简称 = "Approved", 审批ok = true }
        );
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, null, true);

        result.Total.Should().Be(1);
        result.Items.Single().客户简称.Should().Be("Approved");
    }

    // ── UpdateAsync ───────────────────────────────────────────────────────────

    [Fact]
    public async Task UpdateAsync_ReplacesLines()
    {
        var svc = CreateService(out var db);
        db.购销合同s.Add(new 购销合同
        {
            合同编号 = "CGJ001",
            客户简称 = "OldName",
            合计金额 = 0,
            合计数量 = 0,
        });
        db.购销合同明细s.Add(new 购销合同明细 { 合同编号 = "CGJ001", 序号 = "1", 产品名称 = "OldProduct" });
        await db.SaveChangesAsync();

        var req = new SaveCgjghtRequest(
            签订时间: new DateTime(2026, 3, 15),
            外销合同号: "WXH001",
            客户编号: null,
            客户简称: "NewName",
            客户名称: null,
            签订地点: null,
            合同类型: null,
            币别: "USD",
            汇率: 7.2,
            出货日期: null,
            付款方式: null,
            业务员编号: null,
            业务员名称: null,
            备注: null,
            Lines: new List<SaveCgjghtLineRequest>
            {
                new SaveCgjghtLineRequest("1", "P001", "NewProduct", null, 10, "pcs", 50m, 500m, null, null, null, null),
                new SaveCgjghtLineRequest("2", "P002", "AnotherProduct", null, 5, "pcs", 100m, 500m, null, null, null, null),
            }
        );

        var result = await svc.UpdateAsync("CGJ001", req);

        result.客户简称.Should().Be("NewName");
        result.币别.Should().Be("USD");
        result.Lines.Should().HaveCount(2);
        result.Lines.Should().NotContain(l => l.产品名称 == "OldProduct");
        result.Lines.Should().Contain(l => l.产品名称 == "NewProduct");
        // 合计金额 = 500 + 500 = 1000
        result.合计金额.Should().Be(1000);
    }

    [Fact]
    public async Task UpdateAsync_Unknown_Throws()
    {
        var svc = CreateService(out _);
        var req = new SaveCgjghtRequest(
            签订时间: DateTime.Today,
            外销合同号: null, 客户编号: null, 客户简称: "X", 客户名称: null,
            签订地点: null, 合同类型: null, 币别: null, 汇率: null,
            出货日期: null, 付款方式: null, 业务员编号: null, 业务员名称: null, 备注: null,
            Lines: new List<SaveCgjghtLineRequest>()
        );

        var act = async () => await svc.UpdateAsync("NONEXISTENT", req);

        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    // ── DeleteAsync ───────────────────────────────────────────────────────────

    [Fact]
    public async Task DeleteAsync_RemovesAll()
    {
        var svc = CreateService(out var db);
        db.购销合同s.Add(new 购销合同 { 合同编号 = "CGJ001", 客户简称 = "ToDelete" });
        db.购销合同明细s.AddRange(
            new 购销合同明细 { 合同编号 = "CGJ001", 序号 = "1", 产品名称 = "LineA" },
            new 购销合同明细 { 合同编号 = "CGJ001", 序号 = "2", 产品名称 = "LineB" }
        );
        await db.SaveChangesAsync();

        await svc.DeleteAsync("CGJ001");

        db.购销合同s.Any(h => h.合同编号 == "CGJ001").Should().BeFalse();
        db.购销合同明细s.Any(l => l.合同编号 == "CGJ001").Should().BeFalse();
    }

    [Fact]
    public async Task DeleteAsync_Unknown_Throws()
    {
        var svc = CreateService(out _);

        var act = async () => await svc.DeleteAsync("NONEXISTENT");

        await act.Should().ThrowAsync<KeyNotFoundException>();
    }
}
