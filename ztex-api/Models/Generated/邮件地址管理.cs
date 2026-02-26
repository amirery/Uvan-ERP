using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 邮件地址管理
{
    public string? 邮址人名 { get; set; }

    public string 邮件地址 { get; set; } = null!;

    public string? 邮件来源 { get; set; }

    public string? 转发经理 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 转发业务员 { get; set; }

    public bool? 是否自动 { get; set; }

    public string? 国别 { get; set; }

    public string? 客户编号 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 客户名称 { get; set; }

    public bool? 管理员是否处理 { get; set; }

    public DateTime? 管理员处理时间 { get; set; }

    public bool? 部门经理是否转发 { get; set; }

    public DateTime? 部门经理转发时间 { get; set; }

    public int Id { get; set; }
}
