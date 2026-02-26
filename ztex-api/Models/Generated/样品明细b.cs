using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 样品明细b
{
    public string 邮寄单号 { get; set; } = null!;

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public double? 数量 { get; set; }

    public string? 数量单位 { get; set; }

    public decimal? 单价 { get; set; }

    public decimal? 金额 { get; set; }

    public double? 重量 { get; set; }

    public byte[]? 图片 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }
}
