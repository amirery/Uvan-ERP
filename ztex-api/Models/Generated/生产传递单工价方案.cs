using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 生产传递单工价方案
{
    public string 工价方案名称 { get; set; } = null!;

    public string? 产品规格 { get; set; }

    public string? 工序名称 { get; set; }

    public string? 序号 { get; set; }

    public double? 工价 { get; set; }

    public int Id { get; set; }
}
