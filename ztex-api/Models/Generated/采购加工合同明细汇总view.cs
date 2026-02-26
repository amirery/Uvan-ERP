using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 采购加工合同明细汇总view
{
    public string 合同号 { get; set; } = null!;

    public string 数量汇总 { get; set; } = null!;

    public double? 含税金额合计 { get; set; }
}
