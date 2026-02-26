using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 航线价格表
{
    public string? 运输方式 { get; set; }

    public string? 起运港 { get; set; }

    public string? 目的港 { get; set; }

    public double? 每箱单价 { get; set; }

    public double? 每立方单价 { get; set; }

    public double? 空运价格 { get; set; }

    public bool 是否使用 { get; set; }

    public int Id { get; set; }
}
