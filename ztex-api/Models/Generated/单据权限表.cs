using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 单据权限表
{
    public string 人员类型 { get; set; } = null!;

    public string 单据名称 { get; set; } = null!;

    public string? 窗体类别 { get; set; }

    public bool? 启用 { get; set; }

    public string? 主表限制字段 { get; set; }

    public string? 表格限制字段 { get; set; }

    public int Id { get; set; }

    public string? 隐藏控件列表 { get; set; }
}
