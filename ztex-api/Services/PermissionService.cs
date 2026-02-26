using System.Security.Claims;

namespace ZtexApi.Services;

/// <summary>
/// 权限服务
/// 对应 Delphi Values.pas 中的 HasRight(), IsAdmin(), IsManager(), ManType 等函数
/// </summary>
public class PermissionService
{
    /// <summary>
    /// 从 JWT Claims 中提取用户信息（供 Controller 使用）
    /// </summary>
    public static string GetUserId(ClaimsPrincipal user) =>
        user.FindFirstValue(ClaimTypes.NameIdentifier) ?? "";

    public static string GetJob(ClaimsPrincipal user) =>
        user.FindFirstValue("job") ?? "";

    public static string GetMenuRights(ClaimsPrincipal user) =>
        user.FindFirstValue("menu_rights") ?? "";

    public static string GetKhJcList(ClaimsPrincipal user) =>
        user.FindFirstValue("kh_jc_list") ?? "";

    public static int GetManType(ClaimsPrincipal user) =>
        int.TryParse(user.FindFirstValue("man_type"), out var v) ? v : 0;

    // 对应 Values.IsAdmin()
    public static bool IsAdmin(ClaimsPrincipal user) => GetJob(user) == "A";

    // 对应 Values.IsManager()
    public static bool IsManager(ClaimsPrincipal user) =>
        new[] { "A", "B", "C" }.Contains(GetJob(user));

    // 对应 Values.HasRight(rightKey)
    public static bool HasRight(ClaimsPrincipal user, string rightKey)
    {
        if (IsAdmin(user)) return true;
        return GetMenuRights(user).Contains($";{rightKey};");
    }

    // 客户范围检查（对应 AllowAccessBill 中的 PKHJCStrs 判断）
    public static bool IsCustomerAllowed(ClaimsPrincipal user, string khJc)
    {
        if (IsAdmin(user) || IsManager(user)) return true;
        var list = GetKhJcList(user);
        if (string.IsNullOrEmpty(list)) return true;
        return list.Split(';').Contains(khJc);
    }
}
