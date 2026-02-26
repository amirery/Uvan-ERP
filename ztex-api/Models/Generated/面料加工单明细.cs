using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 面料加工单明细
{
    public string 加工单号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? 加工内容 { get; set; }

    public string? 面料规格 { get; set; }

    public string? 花型名称 { get; set; }

    public byte[]? 花型图片 { get; set; }

    public string? 花型颜色 { get; set; }

    public string? 半成品门幅 { get; set; }

    public string? 成品门幅 { get; set; }

    public double? 数量 { get; set; }

    public string? 数量单位 { get; set; }

    public double? 单价 { get; set; }

    public string? 数量浮动范围 { get; set; }

    public string? 明细备注 { get; set; }

    public int Id { get; set; }

    public string? 花型编号 { get; set; }
}
