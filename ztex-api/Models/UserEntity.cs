namespace ZtexApi.Models;

/// <summary>
/// 用户表实体（对应 Delphi Values.pas 中的全局登录用户变量）
/// </summary>
public class UserEntity
{
    public string UserId { get; set; } = "";         // 用户编号 (PUserId)
    public string UserName { get; set; } = "";        // 用户名 (PuserName)
    public string Password { get; set; } = "";        // 密码（MD5 或 BCrypt）
    public string DeptCode { get; set; } = "";        // 部门编号 (PbmBh)
    public string DeptName { get; set; } = "";        // 部门名称 (Pbmmc)
    public string Job { get; set; } = "";             // 工作职责 A-K (PJob)
    public int ManType { get; set; }                  // 人员类型 (ManType)
    public string MenuRights { get; set; } = "";      // 菜单权限 (PMenu)
    public string BindFactory { get; set; } = "";     // 绑定工厂 (PBindFac)
    public string KhJcList { get; set; } = "";        // 客户简称列表 (PKHJCStrs)
    public string CompanyCode { get; set; } = "";     // 公司代码 (PGSDM)
    public bool IsActive { get; set; } = true;
}
