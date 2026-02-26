using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 产品报价表
{
    public string 产品报价编号 { get; set; } = null!;

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    /// <summary>
    /// 尺寸（宽X高）cm
    /// </summary>
    public string? 产品规格 { get; set; }

    public string? 面料 { get; set; }

    public string? 印花方式 { get; set; }

    public string? 门幅 { get; set; }

    public string? 经纬向 { get; set; }

    /// <summary>
    /// 布的成本
    /// </summary>
    public double? 坯布价 { get; set; }

    public double? 不含运税价 { get; set; }

    public double? 每米的面料成本 { get; set; }

    public double? 报价 { get; set; }

    public double? 用料 { get; set; }

    public double? 铅线成本 { get; set; }

    public int Id { get; set; }
}
