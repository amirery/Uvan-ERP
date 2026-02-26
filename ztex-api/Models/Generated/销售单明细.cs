using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 销售单明细
{
    public string Uuid { get; set; } = null!;

    public string 销售单号 { get; set; } = null!;

    public string? 序号 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 客户产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 颜色 { get; set; }

    public string? 袋贴数量 { get; set; }

    public double? 数量 { get; set; }

    public string? 数量单位 { get; set; }

    public double? 箱规 { get; set; }

    public double? 袋数 { get; set; }

    public string? 条码 { get; set; }

    public double? 含税单价 { get; set; }

    public double? 含税金额 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }
}
