using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class BankServiceTests
{
    private static BankService CreateService(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new BankService(db, null!);
    }

    // ── Seed helpers ────────────────────────────────────────────────────────

    private static async Task SeedHeaderAsync(ZtexScaffoldContext db, string no, string? company = null)
    {
        db.银行账主表s.Add(new 银行账主表
        {
            对账单号 = no,
            制单日期 = new DateTime(2026, 1, 1),
            年月 = "2026-01",
            公司 = company ?? "默认公司",
            收入总金额 = 1000,
            支出总金额 = 500,
            审核ok = false,
            部门名称 = "财务部",
            业务员名称 = "张三",
        });
        await db.SaveChangesAsync();
    }

    // ── ListAsync ───────────────────────────────────────────────────────────

    [Fact]
    public async Task ListAsync_NoSearch_ReturnsAllRecords()
    {
        var svc = CreateService(out var db);
        await SeedHeaderAsync(db, "DZD001");
        await SeedHeaderAsync(db, "DZD002");

        var result = await svc.ListAsync(1, 20, null);

        result.Total.Should().Be(2);
        result.Items.Should().HaveCount(2);
    }

    [Fact]
    public async Task ListAsync_SearchByNo_ReturnsMatchingRecord()
    {
        var svc = CreateService(out var db);
        await SeedHeaderAsync(db, "DZD001", "Alpha Corp");
        await SeedHeaderAsync(db, "DZD002", "Beta Ltd");

        var result = await svc.ListAsync(1, 20, "DZD001");

        result.Total.Should().Be(1);
        result.Items.Should().ContainSingle(x => x.对账单号 == "DZD001");
    }

    [Fact]
    public async Task ListAsync_SearchByCompany_ReturnsMatchingRecord()
    {
        var svc = CreateService(out var db);
        await SeedHeaderAsync(db, "DZD001", "Alpha Corp");
        await SeedHeaderAsync(db, "DZD002", "Beta Ltd");

        var result = await svc.ListAsync(1, 20, "Alpha");

        result.Total.Should().Be(1);
        result.Items.Single().公司.Should().Be("Alpha Corp");
    }

    [Fact]
    public async Task ListAsync_SearchNoMatch_ReturnsEmpty()
    {
        var svc = CreateService(out var db);
        await SeedHeaderAsync(db, "DZD001");

        var result = await svc.ListAsync(1, 20, "ZZZNOMATCH");

        result.Total.Should().Be(0);
        result.Items.Should().BeEmpty();
    }

    // ── GetAsync ────────────────────────────────────────────────────────────

    [Fact]
    public async Task GetAsync_KnownNo_ReturnsDetail()
    {
        var svc = CreateService(out var db);
        await SeedHeaderAsync(db, "DZD001", "TestCo");
        db.银行账明细s.Add(new 银行账明细 { 对账单号 = "DZD001", 序号 = "1", 事项摘要 = "收款", 收入 = 200 });
        await db.SaveChangesAsync();

        var result = await svc.GetAsync("DZD001");

        result.Should().NotBeNull();
        result!.对账单号.Should().Be("DZD001");
        result.公司.Should().Be("TestCo");
        result.lines.Should().HaveCount(1);
        result.lines[0].事项摘要.Should().Be("收款");
    }

    [Fact]
    public async Task GetAsync_UnknownNo_ReturnsNull()
    {
        var svc = CreateService(out _);

        var result = await svc.GetAsync("UNKNOWN");

        result.Should().BeNull();
    }

    // ── UpdateAsync ─────────────────────────────────────────────────────────

    [Fact]
    public async Task UpdateAsync_ChangesHeaderFields()
    {
        var svc = CreateService(out var db);
        await SeedHeaderAsync(db, "DZD001", "OldCo");

        var req = new SaveBankRequest
        {
            制单日期 = new DateTime(2026, 3, 1),
            年月 = "2026-03",
            公司 = "NewCo",
            部门名称 = "销售部",
            业务员名称 = "李四",
            Lines = new List<SaveBankLineRequest>
            {
                new SaveBankLineRequest { 序号 = "1", 事项摘要 = "转账", 收入 = 500 }
            }
        };

        await svc.UpdateAsync("DZD001", req);

        var updated = await svc.GetAsync("DZD001");
        updated!.公司.Should().Be("NewCo");
        updated.部门名称.Should().Be("销售部");
        updated.业务员名称.Should().Be("李四");
        updated.lines.Should().HaveCount(1);
        updated.lines[0].事项摘要.Should().Be("转账");
    }

    [Fact]
    public async Task UpdateAsync_ReplacesLines()
    {
        var svc = CreateService(out var db);
        await SeedHeaderAsync(db, "DZD001");
        db.银行账明细s.Add(new 银行账明细 { 对账单号 = "DZD001", 序号 = "1", 事项摘要 = "OldLine" });
        await db.SaveChangesAsync();

        var req = new SaveBankRequest
        {
            公司 = "TestCo",
            Lines = new List<SaveBankLineRequest>
            {
                new SaveBankLineRequest { 序号 = "1", 事项摘要 = "NewLine1" },
                new SaveBankLineRequest { 序号 = "2", 事项摘要 = "NewLine2" },
            }
        };

        await svc.UpdateAsync("DZD001", req);

        var updated = await svc.GetAsync("DZD001");
        updated!.lines.Should().HaveCount(2);
        updated.lines.Should().NotContain(l => l.事项摘要 == "OldLine");
    }

    [Fact]
    public async Task UpdateAsync_UnknownNo_ThrowsKeyNotFoundException()
    {
        var svc = CreateService(out _);
        var act = async () => await svc.UpdateAsync("UNKNOWN", new SaveBankRequest());
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    // ── DeleteAsync ─────────────────────────────────────────────────────────

    [Fact]
    public async Task DeleteAsync_RemovesHeaderAndLines()
    {
        var svc = CreateService(out var db);
        await SeedHeaderAsync(db, "DZD001");
        db.银行账明细s.Add(new 银行账明细 { 对账单号 = "DZD001", 序号 = "1" });
        await db.SaveChangesAsync();

        await svc.DeleteAsync("DZD001");

        var result = await svc.GetAsync("DZD001");
        result.Should().BeNull();
        db.银行账明细s.Any(l => l.对账单号 == "DZD001").Should().BeFalse();
    }

    [Fact]
    public async Task DeleteAsync_UnknownNo_ThrowsKeyNotFoundException()
    {
        var svc = CreateService(out _);
        var act = async () => await svc.DeleteAsync("UNKNOWN");
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }
}
