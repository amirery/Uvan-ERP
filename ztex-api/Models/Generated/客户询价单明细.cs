using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 客户询价单明细
{
    public string 询价单号 { get; set; } = null!;

    public string? 序号 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 产品包装 { get; set; }

    public double? 产品数量 { get; set; }

    public string? 明细币别 { get; set; }

    public double? 产品单价 { get; set; }

    public decimal? 金额 { get; set; }

    public double? 工厂询价 { get; set; }

    public string? 产品特征 { get; set; }

    public string? 证书 { get; set; }

    public string? 备注 { get; set; }

    public string? 图片文件 { get; set; }

    public byte[]? 图片 { get; set; }

    public bool? 是否询厂 { get; set; }

    public int? 客户询价id { get; set; }

    public int? 工厂询价id { get; set; }

    public bool? 工厂价是否确认 { get; set; }

    public string? 单位 { get; set; }

    public int? 最小起订量 { get; set; }

    public int Id { get; set; }

    public double? 换汇率 { get; set; }

    public bool? Is录入 { get; set; }

    public string? 厂家编号 { get; set; }

    public string? 厂家名称 { get; set; }

    public string? 厂家简称 { get; set; }

    public string? 交货时间 { get; set; }
}
