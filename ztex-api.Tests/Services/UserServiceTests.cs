using FluentAssertions;
using ZtexApi.Models.Generated;
using ZtexApi.Services;
using ZtexApi.Tests.Helpers;
using Xunit;

namespace ZtexApi.Tests.Services;

public class UserServiceTests
{
    private static UserService Svc(out ZtexScaffoldContext db)
    {
        db = TestDbContextFactory.Create();
        return new UserService(db);
    }

    [Fact]
    public async Task CreateAsync_StoresUser()
    {
        var svc = Svc(out _);
        var req = new CreateUserRequest("USR001", "张三", "pass123", null, null, "D01", "技术部",
            null, null, "工程师", null, null, null, "启用", null, null, null, null);

        var result = await svc.CreateAsync(req);

        result.Should().NotBeNull();
        result.UserId.Should().Be("USR001");
        result.UserName.Should().Be("张三");
        result.DeptName.Should().Be("技术部");
    }

    [Fact]
    public async Task CreateAsync_DuplicateId_Throws()
    {
        var svc = Svc(out _);
        var req = new CreateUserRequest("USR002", "李四", "pass", null, null, null, null,
            null, null, null, null, null, null, null, null, null, null, null);

        await svc.CreateAsync(req);
        var act = async () => await svc.CreateAsync(req);

        await act.Should().ThrowAsync<InvalidOperationException>();
    }

    [Fact]
    public async Task GetByIdAsync_ReturnsUser()
    {
        var svc = Svc(out _);
        await svc.CreateAsync(new CreateUserRequest("USR003", "王五", "pass", null, null, null, null,
            null, null, null, null, null, null, null, null, null, null, null));

        var result = await svc.GetByIdAsync("USR003");

        result.Should().NotBeNull();
        result!.UserName.Should().Be("王五");
    }

    [Fact]
    public async Task GetByIdAsync_Unknown_ReturnsNull()
    {
        var svc = Svc(out _);
        (await svc.GetByIdAsync("NOTEXIST")).Should().BeNull();
    }

    [Fact]
    public async Task GetListAsync_FiltersSearch()
    {
        var svc = Svc(out var db);
        db.用户表s.AddRange(
            new 用户表 { 编号 = "USR004", 姓名 = "Alice", 菜单权限 = "", 按钮权限 = "" },
            new 用户表 { 编号 = "USR005", 姓名 = "Bob", 菜单权限 = "", 按钮权限 = "" });
        await db.SaveChangesAsync();

        var result = await svc.GetListAsync(1, 20, "Alice", null, null);
        result.Total.Should().Be(1);
        result.Items[0].UserName.Should().Be("Alice");
    }

    [Fact]
    public async Task UpdateAsync_ChangesFields()
    {
        var svc = Svc(out _);
        await svc.CreateAsync(new CreateUserRequest("USR006", "旧名", "pass", null, null, null, null,
            null, null, null, null, null, null, null, null, null, null, null));

        var result = await svc.UpdateAsync("USR006", new UpdateUserRequest(
            "新名", null, null, null, "新部门", null, null, null, null, null, null, "启用", null, null, null, null));

        result.UserName.Should().Be("新名");
        result.DeptName.Should().Be("新部门");
    }

    [Fact]
    public async Task UpdateAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.UpdateAsync("NOTEXIST",
            new UpdateUserRequest("名", null, null, null, null, null, null, null, null, null, null, null, null, null, null, null));
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }

    [Fact]
    public async Task DeleteAsync_SetsStatusToStopped()
    {
        var svc = Svc(out var db);
        await svc.CreateAsync(new CreateUserRequest("USR007", "赵六", "pass", null, null, null, null,
            null, null, null, null, null, null, "启用", null, null, null, null));

        await svc.DeleteAsync("USR007");

        var user = db.用户表s.First(u => u.编号 == "USR007");
        user.状态.Should().Be("停用");
    }

    [Fact]
    public async Task DeleteAsync_Unknown_Throws()
    {
        var svc = Svc(out _);
        var act = async () => await svc.DeleteAsync("NOTEXIST");
        await act.Should().ThrowAsync<KeyNotFoundException>();
    }
}
