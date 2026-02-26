using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 定制订单明细
{
    public string 定制订单号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? 客户订单号 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 客户产品编号 { get; set; }

    public string? 产品类别 { get; set; }

    public string? 花型中文名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 裁剪尺寸 { get; set; }

    public string? 成品尺寸 { get; set; }

    public double? 数量 { get; set; }

    public string? 数量单位 { get; set; }

    public string? 做工要求 { get; set; }

    public string? 包装要求 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }

    public byte[]? 花型图片 { get; set; }
}
