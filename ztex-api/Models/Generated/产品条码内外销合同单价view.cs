using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 产品条码内外销合同单价view
{
    public string 类型 { get; set; } = null!;

    public string 订单号 { get; set; } = null!;

    public string 产品条码 { get; set; } = null!;

    public double? 单价 { get; set; }
}
