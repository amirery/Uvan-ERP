using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class CpckdServiceTests
{
    private static CpckdService CreateService(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new CpckdService(db, null!);
    }

    // ── GetListAsync ──────────────────────────────────────────────────────────

    [Fact]
    public async Task GetListAsync_NoFilter_ReturnsAll()
    {
        var svc = CreateService(out var db);
        db.仓库成品出库单s.AddRange(
            new 仓库成品出库单 { 出库单号 = "CPCK001", 日期 = DateTime.Today, 品名简述 = "产品甲" },
            new 仓库成品出库单 { 出库单号 = "CPCK002", 日期 = DateTime.Today, 品名简述 = "产品乙" }
        );
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, null, null);

        result.Total.Should().Be(2);
        result.Items.Should().HaveCount(2);
    }

    [Fact]
    public async Task GetListAsync_SearchByOrderNo_FiltersCorrectly()
    {
        var svc = CreateService(out var db);
        db.仓库成品出库单s.AddRange(
            new 仓库成品出库单 { 出库单号 = "CPCK001", 订单号 = "SO-2026-001" },
            new 仓库成品出库单 { 出库单号 = "CPCK002", 订单号 = "SO-2026-002" }
        );
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, "SO-2026-001", null);

        result.Total.Should().Be(1);
        result.Items.Single().出库单号.Should().Be("CPCK001");
    }

    [Fact]
    public async Task GetListAsync_FilterByCompleted_ReturnsMatchingRows()
    {
        var svc = CreateService(out var db);
        db.仓库成品出库单s.AddRange(
            new 仓库成品出库单 { 出库单号 = "CPCK001", 完成 = true },
            new 仓库成品出库单 { 出库单号 = "CPCK002", 完成 = false }
        );
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, null, true);

        result.Total.Should().Be(1);
        result.Items.Single().出库单号.Should().Be("CPCK001");
    }

    // ── GetAsync ──────────────────────────────────────────────────────────────

    [Fact]
    public async Task GetAsync_ExistingNo_ReturnsHeaderAndLines()
    {
        var svc = CreateService(out var db);
        db.仓库成品出库单s.Add(new 仓库成品出库单
        {
            出库单号 = "CPCK001",
            日期 = new DateTime(2026, 3, 1),
            仓库名称 = "主仓库",
        });
        db.仓库成品出库单明细s.AddRange(
            new 仓库成品出库单明细 { Ckuuid = Guid.NewGuid().ToString(), 出库单号 = "CPCK001", 序号 = "1", 产品名称 = "产品A", 数量 = 10 },
            new 仓库成品出库单明细 { Ckuuid = Guid.NewGuid().ToString(), 出库单号 = "CPCK001", 序号 = "2", 产品名称 = "产品B", 数量 = 20 }
        );
        await db.SaveChangesAsync();

        var result = await svc.GetAsync("CPCK001");

        result.Should().NotBeNull();
        result!.出库单号.Should().Be("CPCK001");
        result.仓库名称.Should().Be("主仓库");
        result.Lines.Should().HaveCount(2);
    }

    [Fact]
    public async Task GetAsync_UnknownNo_ReturnsNull()
    {
        var svc = CreateService(out _);
        var result = await svc.GetAsync("NONEXISTENT");
        result.Should().BeNull();
    }

    // ── UpdateAsync ───────────────────────────────────────────────────────────

    [Fact]
    public async Task UpdateAsync_ChangesFieldsAndReplacesLines()
    {
        var svc = CreateService(out var db);
        db.仓库成品出库单s.Add(new 仓库成品出库单
        {
            出库单号 = "CPCK001",
            日期 = DateTime.Today,
            仓库名称 = "旧仓库",
        });
        db.仓库成品出库单明细s.Add(new 仓库成品出库单明细
        {
            Ckuuid = Guid.NewGuid().ToString(),
            出库单号 = "CPCK001",
            序号 = "1",
            产品名称 = "旧产品",
            数量 = 5,
        });
        await db.SaveChangesAsync();

        var req = new SaveCpckdRequest(
            日期: new DateTime(2026, 3, 15),
            产品类型: "成品",
            出库日期: null,
            公司抬头: null,
            订单号: "SO-NEW",
            仓库名称: "新仓库",
            品名简述: null,
            部门名称: null,
            制单员名称: "张三",
            备注: null,
            Lines: new List<SaveCpckdLineRequest>
            {
                new SaveCpckdLineRequest("1", null, "P001", "新产品", null, null, 15, "件", null, 100, 1500, null)
            }
        );

        var updated = await svc.UpdateAsync("CPCK001", req);

        updated.仓库名称.Should().Be("新仓库");
        updated.订单号.Should().Be("SO-NEW");
        updated.制单员名称.Should().Be("张三");
        updated.合计数量.Should().Be(15);
        updated.Lines.Should().HaveCount(1);
        updated.Lines[0].产品名称.Should().Be("新产品");
    }

    [Fact]
    public async Task UpdateAsync_UnknownNo_ThrowsKeyNotFoundException()
    {
        var svc = CreateService(out _);
        var req = new SaveCpckdRequest(DateTime.Today, null, null, null, null, null, null, null, null, null, new List<SaveCpckdLineRequest>());

        var act = async () => await svc.UpdateAsync("NONEXISTENT", req);

        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    // ── DeleteAsync ───────────────────────────────────────────────────────────

    [Fact]
    public async Task DeleteAsync_RemovesHeaderAndLines()
    {
        var svc = CreateService(out var db);
        db.仓库成品出库单s.Add(new 仓库成品出库单 { 出库单号 = "CPCK001", 日期 = DateTime.Today });
        db.仓库成品出库单明细s.Add(new 仓库成品出库单明细
        {
            Ckuuid = Guid.NewGuid().ToString(),
            出库单号 = "CPCK001",
            序号 = "1",
        });
        await db.SaveChangesAsync();

        await svc.DeleteAsync("CPCK001");

        var result = await svc.GetAsync("CPCK001");
        result.Should().BeNull();
        db.仓库成品出库单明细s.Count(l => l.出库单号 == "CPCK001").Should().Be(0);
    }

    [Fact]
    public async Task DeleteAsync_UnknownNo_ThrowsKeyNotFoundException()
    {
        var svc = CreateService(out _);
        var act = async () => await svc.DeleteAsync("NONEXISTENT");
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }
}
