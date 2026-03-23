using FluentAssertions;
using System.Security.Claims;
using ZtexApi.Services;
using Xunit;

namespace ZtexApi.Tests.Services;

public class PermissionServiceTests
{
    private static ClaimsPrincipal MakeUser(string userId = "user1", string job = "", string menuRights = "", string khJcList = "", string manType = "0")
    {
        var claims = new[]
        {
            new Claim(ClaimTypes.NameIdentifier, userId),
            new Claim("job", job),
            new Claim("menu_rights", menuRights),
            new Claim("kh_jc_list", khJcList),
            new Claim("man_type", manType),
        };
        return new ClaimsPrincipal(new ClaimsIdentity(claims));
    }

    [Fact]
    public void GetUserId_ReturnsClaim()
    {
        var user = MakeUser("USR001");
        PermissionService.GetUserId(user).Should().Be("USR001");
    }

    [Fact]
    public void IsAdmin_WhenJobIsA_ReturnsTrue()
    {
        var user = MakeUser(job: "A");
        PermissionService.IsAdmin(user).Should().BeTrue();
    }

    [Fact]
    public void IsAdmin_WhenJobIsNotA_ReturnsFalse()
    {
        var user = MakeUser(job: "B");
        PermissionService.IsAdmin(user).Should().BeFalse();
    }

    [Fact]
    public void IsManager_WhenJobIsABC_ReturnsTrue()
    {
        PermissionService.IsManager(MakeUser(job: "A")).Should().BeTrue();
        PermissionService.IsManager(MakeUser(job: "B")).Should().BeTrue();
        PermissionService.IsManager(MakeUser(job: "C")).Should().BeTrue();
    }

    [Fact]
    public void IsManager_WhenJobIsOther_ReturnsFalse()
    {
        var user = MakeUser(job: "D");
        PermissionService.IsManager(user).Should().BeFalse();
    }

    [Fact]
    public void HasRight_AdminAlwaysTrue()
    {
        var user = MakeUser(job: "A", menuRights: "");
        PermissionService.HasRight(user, "SALES").Should().BeTrue();
    }

    [Fact]
    public void HasRight_WhenRightInMenu_ReturnsTrue()
    {
        var user = MakeUser(job: "D", menuRights: ";SALES;REPORT;");
        PermissionService.HasRight(user, "SALES").Should().BeTrue();
    }

    [Fact]
    public void HasRight_WhenRightNotInMenu_ReturnsFalse()
    {
        var user = MakeUser(job: "D", menuRights: ";REPORT;");
        PermissionService.HasRight(user, "SALES").Should().BeFalse();
    }

    [Fact]
    public void IsCustomerAllowed_AdminAlwaysTrue()
    {
        var user = MakeUser(job: "A", khJcList: "KH001");
        PermissionService.IsCustomerAllowed(user, "KH999").Should().BeTrue();
    }

    [Fact]
    public void IsCustomerAllowed_ManagerAlwaysTrue()
    {
        var user = MakeUser(job: "B", khJcList: "KH001");
        PermissionService.IsCustomerAllowed(user, "KH999").Should().BeTrue();
    }

    [Fact]
    public void IsCustomerAllowed_EmptyList_ReturnsTrue()
    {
        var user = MakeUser(job: "D", khJcList: "");
        PermissionService.IsCustomerAllowed(user, "KH999").Should().BeTrue();
    }

    [Fact]
    public void IsCustomerAllowed_WhenInList_ReturnsTrue()
    {
        var user = MakeUser(job: "D", khJcList: "KH001;KH002");
        PermissionService.IsCustomerAllowed(user, "KH001").Should().BeTrue();
    }

    [Fact]
    public void IsCustomerAllowed_WhenNotInList_ReturnsFalse()
    {
        var user = MakeUser(job: "D", khJcList: "KH001;KH002");
        PermissionService.IsCustomerAllowed(user, "KH999").Should().BeFalse();
    }
}
