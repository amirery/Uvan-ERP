using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 外销采购余额
{
    public string? 合同号 { get; set; }

    public string? 产品编号 { get; set; }

    public double 订单数量 { get; set; }

    public double 采购数量 { get; set; }

    public int 采购余额 { get; set; }

    public double 采购余额2 { get; set; }

    public string 备注 { get; set; } = null!;
}
