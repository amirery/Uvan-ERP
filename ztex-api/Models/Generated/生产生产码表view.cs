using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 生产生产码表view
{
    public string 生产码 { get; set; } = null!;

    public int? 编号 { get; set; }

    public string? 订单号 { get; set; }

    public int? 本包数量 { get; set; }

    public int? 每包数量 { get; set; }

    public double? 订单数量 { get; set; }

    public double? 生产数量 { get; set; }

    public string? 生产工序 { get; set; }

    public double? 包数 { get; set; }

    public string? Lduuid { get; set; }

    public int? Ldid { get; set; }

    public int Id { get; set; }
}
