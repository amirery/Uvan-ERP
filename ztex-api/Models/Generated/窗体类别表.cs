using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 窗体类别表
{
    public string 窗体类别 { get; set; } = null!;

    public string? 单据名称 { get; set; }

    public string? 主表表名 { get; set; }

    public string? 从表表名 { get; set; }

    public bool? 开启审批 { get; set; }

    public int Id { get; set; }

    public string? 控件列表 { get; set; }
}
