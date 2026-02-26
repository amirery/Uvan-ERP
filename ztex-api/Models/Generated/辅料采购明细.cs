using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 辅料采购明细
{
    public string 采购编号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public double? 数量 { get; set; }

    public string? 数量单位 { get; set; }

    public double? 单价 { get; set; }

    public double? 总金额 { get; set; }

    public string? 质量要求 { get; set; }

    public int? SourceId { get; set; }

    public int Id { get; set; }
}
