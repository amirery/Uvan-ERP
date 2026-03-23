using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class FhsqdServiceTests
{
    private static FhsqdService CreateService(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new FhsqdService(db, null!);
    }

    [Fact]
    public async Task GetListAsync_FiltersBySearch_MatchesApplyNo()
    {
        var svc = CreateService(out var db);
        db.发货申请单s.AddRange(
            new 发货申请单 { 申请单号 = "FHSQ2026001", 日期 = DateTime.Today, 买方简称 = "客户A" },
            new 发货申请单 { 申请单号 = "FHSQ2026002", 日期 = DateTime.Today, 买方简称 = "客户B" }
        );
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, "FHSQ2026001", null);

        result.Total.Should().Be(1);
        result.Items.Should().ContainSingle(x => x.申请单号 == "FHSQ2026001");
    }

    [Fact]
    public async Task GetListAsync_FiltersBySearch_MatchesBuyerName()
    {
        var svc = CreateService(out var db);
        db.发货申请单s.AddRange(
            new 发货申请单 { 申请单号 = "FHSQ2026001", 买方简称 = "AlphaCo" },
            new 发货申请单 { 申请单号 = "FHSQ2026002", 买方简称 = "BetaCo" }
        );
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, "Alpha", null);

        result.Total.Should().Be(1);
        result.Items.Single().买方简称.Should().Be("AlphaCo");
    }

    [Fact]
    public async Task GetListAsync_FiltersByCompleted()
    {
        var svc = CreateService(out var db);
        db.发货申请单s.AddRange(
            new 发货申请单 { 申请单号 = "FHSQ2026001", 完成 = false },
            new 发货申请单 { 申请单号 = "FHSQ2026002", 完成 = true }
        );
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, null, true);

        result.Total.Should().Be(1);
        result.Items.Single().申请单号.Should().Be("FHSQ2026002");
    }

    [Fact]
    public async Task GetAsync_ReturnsCorrectRecordWithLines()
    {
        var svc = CreateService(out var db);
        db.发货申请单s.Add(new 发货申请单
        {
            申请单号 = "FHSQ2026001",
            日期 = new DateTime(2026, 1, 10),
            买方简称 = "TestBuyer",
            商品描述 = "棉布"
        });
        db.发货申请单明细s.Add(new 发货申请单明细
        {
            申请单号 = "FHSQ2026001",
            序号 = "1",
            Htmxuuid = Guid.NewGuid().ToString(),
            产品名称 = "白棉布",
            出货数量 = 100
        });
        await db.SaveChangesAsync();

        var result = await svc.GetAsync("FHSQ2026001");

        result.Should().NotBeNull();
        result!.申请单号.Should().Be("FHSQ2026001");
        result.买方简称.Should().Be("TestBuyer");
        result.Lines.Should().HaveCount(1);
        result.Lines[0].产品名称.Should().Be("白棉布");
    }

    [Fact]
    public async Task GetAsync_UnknownNo_ReturnsNull()
    {
        var svc = CreateService(out _);
        var result = await svc.GetAsync("NOTEXIST");
        result.Should().BeNull();
    }

    [Fact]
    public async Task UpdateAsync_ChangesFields()
    {
        var svc = CreateService(out var db);
        db.发货申请单s.Add(new 发货申请单
        {
            申请单号 = "FHSQ2026001",
            日期 = DateTime.Today,
            买方简称 = "OldBuyer"
        });
        await db.SaveChangesAsync();

        var req = new SaveFhsqdRequest(
            日期: new DateTime(2026, 3, 1),
            买方简称: "NewBuyer",
            买方名称: "New Buyer Co.",
            商品描述: "新货物",
            申请人: "张三",
            备注: "备注内容",
            部门名称: "销售部",
            业务员名称: "李四",
            卖方简称: "SellerX",
            Lines: new List<SaveFhsqdLineRequest>
            {
                new SaveFhsqdLineRequest("1", "DO001", "P001", "产品A", "规格A", "件", "数量单位A", 50, 10.0, 500.0, "")
            }
        );

        var result = await svc.UpdateAsync("FHSQ2026001", req);

        result.买方简称.Should().Be("NewBuyer");
        result.商品描述.Should().Be("新货物");
        result.Lines.Should().HaveCount(1);
    }

    [Fact]
    public async Task UpdateAsync_UnknownNo_ThrowsKeyNotFoundException()
    {
        var svc = CreateService(out _);
        var req = new SaveFhsqdRequest(DateTime.Today, "X", null, null, null, null, null, null, null,
            Lines: new List<SaveFhsqdLineRequest>());
        var act = async () => await svc.UpdateAsync("NOTEXIST", req);
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task DeleteAsync_RemovesHeaderAndLines()
    {
        var svc = CreateService(out var db);
        db.发货申请单s.Add(new 发货申请单 { 申请单号 = "FHSQ2026001", 日期 = DateTime.Today });
        db.发货申请单明细s.Add(new 发货申请单明细
        {
            申请单号 = "FHSQ2026001",
            序号 = "1",
            Htmxuuid = Guid.NewGuid().ToString()
        });
        await db.SaveChangesAsync();

        await svc.DeleteAsync("FHSQ2026001");

        var header = await svc.GetAsync("FHSQ2026001");
        header.Should().BeNull();
        db.发货申请单明细s.Where(l => l.申请单号 == "FHSQ2026001").Should().BeEmpty();
    }

    [Fact]
    public async Task DeleteAsync_UnknownNo_ThrowsKeyNotFoundException()
    {
        var svc = CreateService(out _);
        var act = async () => await svc.DeleteAsync("NOTEXIST");
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }
}
