using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 生产传递单装箱单
{
    public string 生产传递单号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 颜色 { get; set; }

    public double? 数量 { get; set; }

    public string? 箱号 { get; set; }

    public double? 单箱数 { get; set; }

    public double? 箱数 { get; set; }

    public string? 单件毛重 { get; set; }

    public string? 单件净重 { get; set; }

    public double? 体积 { get; set; }

    public string? 纸箱尺寸 { get; set; }

    public string? 装箱备注 { get; set; }

    public int Id { get; set; }

    public string? 客户产品编号 { get; set; }
}
