using ZtexApi.Services;

namespace ZtexApi.Middleware;

/// <summary>
/// 客户范围访问控制中间件
/// 对应 Delphi Base_Frm.pas 中的 AllowAccessBill() 逻辑
/// 对于带 khJc 参数的请求，检查当前用户是否有权访问该客户的单据
/// </summary>
public class CustomerScopeMiddleware
{
    private readonly RequestDelegate _next;

    public CustomerScopeMiddleware(RequestDelegate next)
    {
        _next = next;
    }

    public async Task InvokeAsync(HttpContext context)
    {
        // 只检查已登录用户
        if (context.User.Identity?.IsAuthenticated == true)
        {
            // 请求参数中如果有 khJc（客户简称），检查访问权限
            var khJc = context.Request.Query["khJc"].FirstOrDefault()
                ?? context.Request.RouteValues["khJc"]?.ToString();

            if (!string.IsNullOrEmpty(khJc))
            {
                if (!PermissionService.IsCustomerAllowed(context.User, khJc))
                {
                    context.Response.StatusCode = 403;
                    await context.Response.WriteAsJsonAsync(new
                    {
                        message = $"无权访问客户 [{khJc}] 的相关单据"
                    });
                    return;
                }
            }
        }

        await _next(context);
    }
}
