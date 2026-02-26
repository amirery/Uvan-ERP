using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 生产传递单装箱单明细view
{
    public string? Htmxuuid { get; set; }

    public string 生产传递单号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? 订单号 { get; set; }

    public string? 花型中文名称 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 产品条码 { get; set; }

    public double? 数量 { get; set; }

    public double? 装箱数量 { get; set; }

    public double? 箱数 { get; set; }

    public string? 箱重 { get; set; }

    public double? 总箱重 { get; set; }

    public double? 单价 { get; set; }

    public double? 金额 { get; set; }

    public double? 体积 { get; set; }

    public string? 箱规 { get; set; }

    public string? 备注 { get; set; }

    public string? 流转码 { get; set; }

    public string 产品编号 { get; set; } = null!;

    public string? 客户产品编号 { get; set; }

    public string? 数量单位 { get; set; }

    public string? 颜色 { get; set; }

    public int Id { get; set; }
}
