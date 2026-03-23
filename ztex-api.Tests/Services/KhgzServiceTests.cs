using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class KhgzServiceTests
{
    private static KhgzService CreateService(out ZtexApi.Models.Generated.ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new KhgzService(db);
    }

    [Fact]
    public async Task CreateAsync_ReturnsNewRecord()
    {
        var svc = CreateService(out _);
        var req = new SaveKhgzRequest(
            日期: new DateTime(2026, 1, 15),
            客户简称: "TestCo",
            客户名称: "Test Company Ltd",
            客户等级: "A",
            来源: "展会",
            联系人: "张三",
            邮箱: "zhang@test.com",
            联系方式: "13800138000",
            公司网站: null,
            市场: "欧洲",
            地址: "上海",
            成交状态: "洽谈中",
            采购产品: "电子产品",
            成交订单: null,
            成交时间: null,
            成交金额: null,
            备注: null,
            开发人: "李四",
            部门名称: "销售部",
            业务员名称: "王五",
            客户国别: "德国",
            下单周期: null,
            跟进情况: null
        );

        var result = await svc.CreateAsync(req);

        result.Should().NotBeNull();
        result.Uuid.Should().NotBeNullOrEmpty();
        result.客户简称.Should().Be("TestCo");
        result.客户名称.Should().Be("Test Company Ltd");
        result.市场.Should().Be("欧洲");
        result.开发人.Should().Be("李四");
    }

    [Fact]
    public async Task GetAsync_ReturnsCorrectRecord()
    {
        var svc = CreateService(out _);
        var req = new SaveKhgzRequest(new DateTime(2026, 2, 1), "Alpha", "Alpha Co", null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null);

        var created = await svc.CreateAsync(req);
        var fetched = await svc.GetAsync(created.Uuid);

        fetched.Should().NotBeNull();
        fetched!.客户简称.Should().Be("Alpha");
        fetched.Uuid.Should().Be(created.Uuid);
    }

    [Fact]
    public async Task GetAsync_UnknownUuid_ReturnsNull()
    {
        var svc = CreateService(out _);
        var result = await svc.GetAsync(Guid.NewGuid().ToString());
        result.Should().BeNull();
    }

    [Fact]
    public async Task UpdateAsync_ChangesFields()
    {
        var svc = CreateService(out _);
        var req = new SaveKhgzRequest(DateTime.Today, "OldName", null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null);
        var created = await svc.CreateAsync(req);

        var updateReq = req with { 客户简称 = "NewName", 成交状态 = "已成交" };
        var updated = await svc.UpdateAsync(created.Uuid, updateReq);

        updated.客户简称.Should().Be("NewName");
        updated.成交状态.Should().Be("已成交");
    }

    [Fact]
    public async Task UpdateAsync_UnknownUuid_ThrowsKeyNotFoundException()
    {
        var svc = CreateService(out _);
        var req = new SaveKhgzRequest(DateTime.Today, "X", null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null);
        var act = async () => await svc.UpdateAsync(Guid.NewGuid().ToString(), req);
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task DeleteAsync_RemovesRecord()
    {
        var svc = CreateService(out _);
        var req = new SaveKhgzRequest(DateTime.Today, "ToDelete", null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null);
        var created = await svc.CreateAsync(req);

        await svc.DeleteAsync(created.Uuid);

        var fetched = await svc.GetAsync(created.Uuid);
        fetched.Should().BeNull();
    }

    [Fact]
    public async Task DeleteAsync_UnknownUuid_ThrowsKeyNotFoundException()
    {
        var svc = CreateService(out _);
        var act = async () => await svc.DeleteAsync(Guid.NewGuid().ToString());
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task GetListAsync_FiltersBySearch()
    {
        var svc = CreateService(out _);
        await svc.CreateAsync(new SaveKhgzRequest(DateTime.Today, "Alpha Corp", null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, "张三", null, null, null, null, null));
        await svc.CreateAsync(new SaveKhgzRequest(DateTime.Today, "Beta Ltd", null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, "李四", null, null, null, null, null));

        var result = await svc.GetListAsync(1, 20, "Alpha", null);

        result.Total.Should().Be(1);
        result.Items.Should().ContainSingle(x => x.客户简称 == "Alpha Corp");
    }

    [Fact]
    public async Task GetListAsync_FiltersByCompleted()
    {
        var svc = CreateService(out var db);
        var id1 = Guid.NewGuid().ToString();
        var id2 = Guid.NewGuid().ToString();
        db.客户跟踪表s.AddRange(
            new 客户跟踪表 { Uuid = id1, 日期 = DateTime.Today, 客户简称 = "Active", 完成 = false },
            new 客户跟踪表 { Uuid = id2, 日期 = DateTime.Today, 客户简称 = "Done", 完成 = true }
        );
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, null, true);

        result.Total.Should().Be(1);
        result.Items.Single().客户简称.Should().Be("Done");
    }
}
