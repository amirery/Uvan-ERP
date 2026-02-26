using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 邮件发件箱
{
    public string 邮件id { get; set; } = null!;

    public string? From名称 { get; set; }

    public string? From地址 { get; set; }

    public string? To地址 { get; set; }

    public string? Cc地址 { get; set; }

    public DateTime? 发送时间 { get; set; }

    public string? 主题 { get; set; }

    public bool? 有无附件 { get; set; }

    public double? 邮件大小 { get; set; }

    public string? 状态 { get; set; }

    public string? 注释 { get; set; }

    public string? 标签 { get; set; }

    public int? 优先级 { get; set; }

    public int? 安全级别 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public int Id { get; set; }
}
