using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 部门表
{
    public string 部门编号 { get; set; } = null!;

    public string 部门名称 { get; set; } = null!;

    public string? 英文名称 { get; set; }

    public string? 中文地址 { get; set; }

    public string? 英文地址 { get; set; }

    public string? 部门经理 { get; set; }

    public int Id { get; set; }
}
