using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class SalesContractServiceTests
{
    private static SalesContractService CreateService(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new SalesContractService(db, null!);
    }

    // ── GetAsync ─────────────────────────────────────────────────────────────

    [Fact]
    public async Task GetAsync_ReturnsHeaderAndLines()
    {
        var svc = CreateService(out var db);
        db.外销合同s.Add(new 外销合同
        {
            合同号 = "WXH001",
            日期 = new DateTime(2026, 1, 10),
            客户简称 = "TestCo",
        });
        db.外销合同明细s.AddRange(
            new 外销合同明细 { 合同号 = "WXH001", 序号 = "1", 产品名称 = "产品A", 总金额 = 100 },
            new 外销合同明细 { 合同号 = "WXH001", 序号 = "2", 产品名称 = "产品B", 总金额 = 200 }
        );
        await db.SaveChangesAsync();

        var result = await svc.GetAsync("WXH001");

        result.Should().NotBeNull();
        result!.合同号.Should().Be("WXH001");
        result.客户简称.Should().Be("TestCo");
        result.Lines.Should().HaveCount(2);
        result.Lines.Select(l => l.产品名称).Should().BeEquivalentTo(new[] { "产品A", "产品B" });
    }

    [Fact]
    public async Task GetAsync_UnknownNo_ReturnsNull()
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
        db.外销合同s.AddRange(
            new 外销合同 { 合同号 = "WXH001", 客户简称 = "Alpha Corp" },
            new 外销合同 { 合同号 = "WXH002", 客户简称 = "Beta Ltd" }
        );
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, "Alpha", null, null);

        result.Total.Should().Be(1);
        result.Items.Should().ContainSingle(x => x.客户简称 == "Alpha Corp");
    }

    [Fact]
    public async Task GetListAsync_FiltersCompleted()
    {
        var svc = CreateService(out var db);
        db.外销合同s.AddRange(
            new 外销合同 { 合同号 = "WXH001", 客户简称 = "Active", 完成 = false },
            new 外销合同 { 合同号 = "WXH002", 客户简称 = "Done", 完成 = true }
        );
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, null, true, null);

        result.Total.Should().Be(1);
        result.Items.Single().客户简称.Should().Be("Done");
    }

    // ── UpdateAsync ───────────────────────────────────────────────────────────

    [Fact]
    public async Task UpdateAsync_UpdatesHeaderAndReplacesLines()
    {
        var svc = CreateService(out var db);
        db.外销合同s.Add(new 外销合同 { 合同号 = "WXH001", 客户简称 = "OldName" });
        db.外销合同明细s.Add(new 外销合同明细 { 合同号 = "WXH001", 序号 = "1", 产品名称 = "OldProduct" });
        await db.SaveChangesAsync();

        var req = new SaveContractRequest(
            日期: new DateTime(2026, 3, 1),
            客户编号: null,
            客户简称: "NewName",
            客户名称: null,
            客户订单号: null,
            外币币别: "USD",
            贸易方式: null,
            价格条款: null,
            付款方式: null,
            付款说明: null,
            装船时间: null,
            运输方式: null,
            起运港口: null,
            目的港口: null,
            备货天数: null,
            业务员编号: null,
            业务员名称: null,
            备注: null,
            品名简述: null,
            Lines: new List<SaveContractLineRequest>
            {
                new SaveContractLineRequest("1", "P001", "NewProduct", null, null, 10, "pcs", 50, 500, null, null, null, null, null, null),
                new SaveContractLineRequest("2", "P002", "AnotherProduct", null, null, 5, "pcs", 100, 500, null, null, null, null, null, null),
            }
        );

        var result = await svc.UpdateAsync("WXH001", req);

        result.客户简称.Should().Be("NewName");
        result.外币币别.Should().Be("USD");
        result.Lines.Should().HaveCount(2);
        result.Lines.Should().NotContain(l => l.产品名称 == "OldProduct");
        result.Lines.Should().Contain(l => l.产品名称 == "NewProduct");
    }

    [Fact]
    public async Task UpdateAsync_UnknownNo_ThrowsKeyNotFoundException()
    {
        var svc = CreateService(out _);
        var req = new SaveContractRequest(
            日期: DateTime.Today,
            客户编号: null, 客户简称: "X", 客户名称: null, 客户订单号: null,
            外币币别: null, 贸易方式: null, 价格条款: null, 付款方式: null, 付款说明: null,
            装船时间: null, 运输方式: null, 起运港口: null, 目的港口: null, 备货天数: null,
            业务员编号: null, 业务员名称: null, 备注: null, 品名简述: null,
            Lines: new List<SaveContractLineRequest>()
        );

        var act = async () => await svc.UpdateAsync("NONEXISTENT", req);

        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    // ── DeleteAsync ───────────────────────────────────────────────────────────

    [Fact]
    public async Task DeleteAsync_RemovesHeaderAndLines()
    {
        var svc = CreateService(out var db);
        db.外销合同s.Add(new 外销合同 { 合同号 = "WXH001", 客户简称 = "ToDelete" });
        db.外销合同明细s.AddRange(
            new 外销合同明细 { 合同号 = "WXH001", 序号 = "1", 产品名称 = "LineA" },
            new 外销合同明细 { 合同号 = "WXH001", 序号 = "2", 产品名称 = "LineB" }
        );
        await db.SaveChangesAsync();

        await svc.DeleteAsync("WXH001");

        db.外销合同s.Any(h => h.合同号 == "WXH001").Should().BeFalse();
        db.外销合同明细s.Any(l => l.合同号 == "WXH001").Should().BeFalse();
    }

    [Fact]
    public async Task DeleteAsync_UnknownNo_ThrowsKeyNotFoundException()
    {
        var svc = CreateService(out _);

        var act = async () => await svc.DeleteAsync("NONEXISTENT");

        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    // ── RecalcTotals ──────────────────────────────────────────────────────────

    [Fact]
    public async Task RecalcTotals_SumsLinesCorrectly()
    {
        var svc = CreateService(out var db);
        db.外销合同s.Add(new 外销合同 { 合同号 = "WXH001", 合计金额 = 0 });
        await db.SaveChangesAsync();

        var req = new SaveContractRequest(
            日期: DateTime.Today,
            客户编号: null, 客户简称: null, 客户名称: null, 客户订单号: null,
            外币币别: null, 贸易方式: null, 价格条款: null, 付款方式: null, 付款说明: null,
            装船时间: null, 运输方式: null, 起运港口: null, 目的港口: null, 备货天数: null,
            业务员编号: null, 业务员名称: null, 备注: null, 品名简述: null,
            Lines: new List<SaveContractLineRequest>
            {
                new SaveContractLineRequest("1", null, "Product1", null, null, 2, "pcs", 150, 300, null, null, null, null, null, null),
                new SaveContractLineRequest("2", null, "Product2", null, null, 3, "pcs", 200, 600, null, null, null, null, null, null),
            }
        );

        var result = await svc.UpdateAsync("WXH001", req);

        // 合计金额 = 300 + 600 = 900
        result.合计金额.Should().Be(900);
    }
}
