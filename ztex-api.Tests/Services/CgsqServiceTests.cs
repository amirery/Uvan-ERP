using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class CgsqServiceTests
{
    private static CgsqService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new CgsqService(db);
    }

    [Fact]
    public async Task CreateAsync_ReturnsNewRecord()
    {
        var svc = Svc(out _);
        var req = new SaveCgsqRequest(DateTime.Today, "采购部", "张三", null, "ORD001", "客A", "李四", "销售部",
            new List<SaveCgsqLineRequest> { new("1", "P001", "布料", "50cm", "100", null) });

        var result = await svc.CreateAsync(req);

        result.Should().NotBeNull();
        result.Uuid.Should().NotBeNullOrEmpty();
        result.申请人.Should().Be("张三");
        result.Lines.Should().HaveCount(1);
        result.Lines[0].产品名称.Should().Be("布料");
    }

    [Fact]
    public async Task GetAsync_ReturnsRecord()
    {
        var svc = Svc(out _);
        var created = await svc.CreateAsync(new SaveCgsqRequest(DateTime.Today, "部门A", "王五", null, null, null, null, null, new()));
        var result = await svc.GetAsync(created.Uuid);

        result.Should().NotBeNull();
        result!.申请人.Should().Be("王五");
    }

    [Fact]
    public async Task GetAsync_Unknown_ReturnsNull()
    {
        var svc = Svc(out _);
        (await svc.GetAsync(Guid.NewGuid().ToString())).Should().BeNull();
    }

    [Fact]
    public async Task UpdateAsync_ReplacesLines()
    {
        var svc = Svc(out _);
        var created = await svc.CreateAsync(new SaveCgsqRequest(DateTime.Today, "部门", "申请人", null, "ORD", "客", "业务员", null,
            new List<SaveCgsqLineRequest> { new("1", "P001", "旧品", null, "50", null) }));

        var updated = await svc.UpdateAsync(created.Uuid, new SaveCgsqRequest(DateTime.Today, "部门", "申请人2", null, "ORD", "客", "业务员", null,
            new List<SaveCgsqLineRequest> { new("1", "P002", "新品", null, "80", null) }));

        updated.申请人.Should().Be("申请人2");
        updated.Lines.Should().HaveCount(1);
        updated.Lines[0].产品名称.Should().Be("新品");
    }

    [Fact]
    public async Task UpdateAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.UpdateAsync(Guid.NewGuid().ToString(),
            new SaveCgsqRequest(null, null, null, null, null, null, null, null, new()));
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task DeleteAsync_RemovesAll()
    {
        var svc = Svc(out _);
        var created = await svc.CreateAsync(new SaveCgsqRequest(DateTime.Today, null, "申请人", null, null, null, null, null,
            new List<SaveCgsqLineRequest> { new("1", null, "产品", null, "10", null) }));

        await svc.DeleteAsync(created.Uuid);

        (await svc.GetAsync(created.Uuid)).Should().BeNull();
    }

    [Fact]
    public async Task DeleteAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.DeleteAsync(Guid.NewGuid().ToString());
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task GetListAsync_FiltersCompleted()
    {
        var svc = Svc(out var db);
        var uuid1 = Guid.NewGuid().ToString();
        var uuid2 = Guid.NewGuid().ToString();
        db.采购申请表s.AddRange(
            new 采购申请表 { Uuid = uuid1, 申请日期 = DateTime.Today, 完成 = true },
            new 采购申请表 { Uuid = uuid2, 申请日期 = DateTime.Today, 完成 = false });
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, null, true);
        result.Total.Should().Be(1);
        result.Items[0].Uuid.Should().Be(uuid1);
    }
}
