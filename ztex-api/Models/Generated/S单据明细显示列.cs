using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class S单据明细显示列
{
    public string 单据类型 { get; set; } = null!;

    public string 分组类型 { get; set; } = null!;

    public string 字段名称 { get; set; } = null!;

    public int? 列序号 { get; set; }

    public string? 显示标题 { get; set; }

    public int? 显示宽度 { get; set; }

    public bool? 是否可见 { get; set; }

    public string? 临时标记 { get; set; }

    public int Id { get; set; }

    public int? 带区 { get; set; }
}
