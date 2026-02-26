using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 样品明细
{
    public string 样品单号 { get; set; } = null!;

    public string? 序号 { get; set; }

    public string? 类型 { get; set; }

    public string? 订单号 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public double? 数量 { get; set; }

    public string? 数量单位 { get; set; }

    public decimal? 单价 { get; set; }

    public decimal? 金额 { get; set; }

    public double? 重量 { get; set; }

    public byte[]? 图片 { get; set; }

    public string? 供应商 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }

    public string? 合同编号 { get; set; }

    public string? 厂家编号 { get; set; }

    public string? 厂家简称 { get; set; }

    public string? 厂家名称 { get; set; }

    public double? 需发配件 { get; set; }

    public double? 实发配件 { get; set; }

    public double? 应发配件 { get; set; }

    public int? 采购id { get; set; }
}
