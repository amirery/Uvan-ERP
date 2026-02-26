using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 产品条码表
{
    public string 产品条码 { get; set; } = null!;

    public string? 货品编码 { get; set; }

    public string? 货品名称 { get; set; }

    public string? 颜色 { get; set; }

    public string? 尺寸 { get; set; }

    public string? 工艺 { get; set; }

    public string? 箱规 { get; set; }

    public double? 初始箱数 { get; set; }

    public double? 初始数量 { get; set; }

    public int Id { get; set; }
}
