using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 工厂询价单明细
{
    public string 询价单号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? 产品类别 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 数量单位 { get; set; }

    public double? 产品单价 { get; set; }

    public string? 含税 { get; set; }

    public string? 含运费 { get; set; }

    public string? 价格有效期 { get; set; }

    public string? 备注 { get; set; }

    public bool? 是否询厂 { get; set; }

    public double? 工厂询价 { get; set; }

    public bool? 确认 { get; set; }

    public string? 客户询价单号 { get; set; }

    public int? 客户询价id { get; set; }

    public int Id { get; set; }
}
