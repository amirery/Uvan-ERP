using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 邮件收件箱
{
    public string 邮件id { get; set; } = null!;

    public string? From名称 { get; set; }

    public string? From地址 { get; set; }

    public string? To地址 { get; set; }

    public string? Cc地址 { get; set; }

    public DateTime? 接收时间 { get; set; }

    public DateTime? 邮件时间 { get; set; }

    public string? 时区 { get; set; }

    public string? 主题 { get; set; }

    public bool? 有无附件 { get; set; }

    public double? 邮件大小 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public bool? 新邮件 { get; set; }

    public DateTime? 阅读时间 { get; set; }

    public string? 阅读人 { get; set; }

    public string? 管理员转发类型 { get; set; }

    public bool? 管理员是否转发 { get; set; }

    public DateTime? 管理员转发时间 { get; set; }

    public string? 管理员签名 { get; set; }

    public bool? 部门经理是否已读 { get; set; }

    public DateTime? 部门经理阅读时间 { get; set; }

    public string? 部门经理签名 { get; set; }

    public string? 业务员是否已读 { get; set; }

    public DateTime? 业务员阅读时间 { get; set; }

    public string? 业务员签名 { get; set; }

    public bool? 业务员是否回复 { get; set; }

    public DateTime? 业务员回复时间 { get; set; }

    public string? 业务员回复签名 { get; set; }

    public string? 状态 { get; set; }

    public string? 注释 { get; set; }

    public string? 标签 { get; set; }

    public int? 优先级 { get; set; }

    public int? 安全级别 { get; set; }

    public int Id { get; set; }
}
