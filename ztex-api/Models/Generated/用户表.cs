using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 用户表
{
    public string 编号 { get; set; } = null!;

    public string 姓名 { get; set; } = null!;

    public string? 英文名 { get; set; }

    public bool? 性别 { get; set; }

    public string? 部门编号 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 部门英文名 { get; set; }

    public string? 邮箱地址 { get; set; }

    public string? 人员类型 { get; set; }

    public string? 客户列表 { get; set; }

    public string? 岗位 { get; set; }

    public string? 职务 { get; set; }

    public bool? 管理员 { get; set; }

    public string? 审批经理 { get; set; }

    public string? 菜单权限 { get; set; }

    public string? 按钮权限 { get; set; }

    public string? 产品属性权限 { get; set; }

    public string? 密码 { get; set; }

    public DateTime? 密码日期 { get; set; }

    public string? 电话 { get; set; }

    public string? 传真 { get; set; }

    public string? Email { get; set; }

    public string? 使用人员 { get; set; }

    public int? 序号 { get; set; }

    public string? 编辑对象 { get; set; }

    public string? 所属公司 { get; set; }

    public string? 查看对象 { get; set; }

    public string? 上级领导 { get; set; }

    public string? 状态 { get; set; }

    public int Id { get; set; }

    public string? 所属工厂 { get; set; }

    public byte[]? 员工签名 { get; set; }

    public DateTime? 更新时间 { get; set; }
}
