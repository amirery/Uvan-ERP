using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class F外币汇率表
{
    public string 编码 { get; set; } = null!;

    public string? 简写 { get; set; }

    public string? 符号 { get; set; }

    public string? 全称 { get; set; }

    public string? 中文名 { get; set; }

    public string? 英文名 { get; set; }

    public double? 汇率 { get; set; }

    public string? 海关编号 { get; set; }

    public int Id { get; set; }
}
