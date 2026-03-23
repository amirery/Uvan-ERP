using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class EmployeeServiceTests
{
    private static EmployeeService CreateService(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new EmployeeService(db);
    }

    [Fact]
    public async Task CreateAsync_ReturnsNewEmployee()
    {
        var svc = CreateService(out _);
        var req = new SaveEmployeeRequest(
            编号: "EMP001",
            姓名: "张三",
            所属公司: "ZTEX",
            所属部门: "销售部",
            性别: "男",
            出生年月: new DateTime(1990, 5, 1),
            身份证号: "310000199005011234",
            联系电话: "13800138000",
            电子邮箱: "zhangsan@ztex.com",
            入职日期: new DateTime(2020, 1, 1),
            合同到期日期: new DateTime(2025, 12, 31),
            基本工资: 5000,
            月工资: 8000,
            岗位级别: "初级",
            启用: true
        );

        var result = await svc.CreateAsync(req);

        result.Should().NotBeNull();
        result.SysId.Should().NotBeNullOrEmpty();
        result.姓名.Should().Be("张三");
        result.编号.Should().Be("EMP001");
        result.启用.Should().BeTrue();
    }

    [Fact]
    public async Task CreateAsync_DefaultsEnabledToTrue()
    {
        var svc = CreateService(out _);
        var req = new SaveEmployeeRequest("EMP002", "李四", null, null, null, null, null, null, null, null, null, null, null, null, null);

        var result = await svc.CreateAsync(req);

        result.启用.Should().BeTrue();
    }

    [Fact]
    public async Task GetAsync_ReturnsEmployee()
    {
        var svc = CreateService(out _);
        var req = new SaveEmployeeRequest("EMP003", "王五", "ZTEX", "技术部", null, null, null, null, null, null, null, null, null, null, true);
        var created = await svc.CreateAsync(req);

        var fetched = await svc.GetAsync(created.SysId);

        fetched.Should().NotBeNull();
        fetched!.姓名.Should().Be("王五");
        fetched.SysId.Should().Be(created.SysId);
    }

    [Fact]
    public async Task GetAsync_UnknownId_ReturnsNull()
    {
        var svc = CreateService(out _);
        var result = await svc.GetAsync(Guid.NewGuid().ToString());
        result.Should().BeNull();
    }

    [Fact]
    public async Task UpdateAsync_ChangesFields()
    {
        var svc = CreateService(out _);
        var req = new SaveEmployeeRequest("EMP004", "赵六", null, "销售部", null, null, null, null, null, null, null, null, null, null, true);
        var created = await svc.CreateAsync(req);

        var updateReq = req with { 所属部门 = "财务部", 岗位级别 = "高级" };
        var updated = await svc.UpdateAsync(created.SysId, updateReq);

        updated.所属部门.Should().Be("财务部");
        updated.岗位级别.Should().Be("高级");
    }

    [Fact]
    public async Task UpdateAsync_UnknownId_ThrowsKeyNotFoundException()
    {
        var svc = CreateService(out _);
        var req = new SaveEmployeeRequest("X", "X", null, null, null, null, null, null, null, null, null, null, null, null, null);
        var act = async () => await svc.UpdateAsync(Guid.NewGuid().ToString(), req);
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task DeleteAsync_SoftDeletesEmployee()
    {
        var svc = CreateService(out var db);
        var req = new SaveEmployeeRequest("EMP005", "钱七", null, null, null, null, null, null, null, null, null, null, null, null, true);
        var created = await svc.CreateAsync(req);

        await svc.DeleteAsync(created.SysId);

        // Soft delete: record still exists in DB but 删除=true
        var raw = await db.Sys员工信息表s.FindAsync(created.SysId);
        raw.Should().NotBeNull();
        raw!.删除.Should().BeTrue();
    }

    [Fact]
    public async Task GetListAsync_ExcludesSoftDeleted()
    {
        var svc = CreateService(out var db);
        var id = Guid.NewGuid().ToString();
        db.Sys员工信息表s.Add(new Sys员工信息表 { SysId = id, 编号 = "D001", 姓名 = "已删除员工", 删除 = true });
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, null);

        result.Items.Should().NotContain(x => x.SysId == id);
    }

    [Fact]
    public async Task GetListAsync_FiltersActiveBySearch()
    {
        var svc = CreateService(out var db);
        db.Sys员工信息表s.AddRange(
            new Sys员工信息表 { SysId = Guid.NewGuid().ToString(), 编号 = "A001", 姓名 = "Alice", 删除 = false },
            new Sys员工信息表 { SysId = Guid.NewGuid().ToString(), 编号 = "B001", 姓名 = "Bob", 删除 = false }
        );
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, "Alice");

        result.Total.Should().Be(1);
        result.Items.Single().姓名.Should().Be("Alice");
    }

    [Fact]
    public async Task DeleteAsync_UnknownId_ThrowsKeyNotFoundException()
    {
        var svc = CreateService(out _);
        var act = async () => await svc.DeleteAsync(Guid.NewGuid().ToString());
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }
}
