using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 发票费用明细汇总view
{
    public string? 订单号 { get; set; }

    public double? 报关费 { get; set; }

    public double? 运费 { get; set; }

    public double? 验货费 { get; set; }

    public double? 制版费 { get; set; }

    public double? 测试费 { get; set; }

    public double? 其他杂费 { get; set; }
}
