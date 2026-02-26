using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 订单总成本汇总view
{
    public string? 订单号 { get; set; }

    public double? 订单总成本 { get; set; }

    public double? 面料成本 { get; set; }

    public double? 辅料成本 { get; set; }

    public double? 成品加工成本 { get; set; }

    public double? 运费金额 { get; set; }

    public decimal? 费用金额 { get; set; }
}
