using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 发货申请单明细
{
    public string 申请单号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string Htmxuuid { get; set; } = null!;

    public string? 订单号 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 颜色 { get; set; }

    public string? 数量单位 { get; set; }

    public double? 出货数量 { get; set; }

    public double? 单价 { get; set; }

    public double? 金额 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }
}
