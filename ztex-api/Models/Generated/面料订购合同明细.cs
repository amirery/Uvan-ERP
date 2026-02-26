using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 面料订购合同明细
{
    public string 合同号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? 名称 { get; set; }

    public string? 花型编号 { get; set; }

    public byte[]? 花型图片 { get; set; }

    public string? 门幅 { get; set; }

    public double? 数量 { get; set; }

    public string? 数量单位 { get; set; }

    public string? 规格 { get; set; }

    public string? 要求 { get; set; }

    public double? 单价 { get; set; }

    public int Id { get; set; }
}
