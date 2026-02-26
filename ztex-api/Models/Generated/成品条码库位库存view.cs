using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 成品条码库位库存view
{
    public string? 流转码 { get; set; }

    public string 库位名称 { get; set; } = null!;

    public double? 库存箱数 { get; set; }

    public double? 库存数量 { get; set; }
}
