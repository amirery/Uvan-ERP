using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 半成品检验报告明细
{
    public string Uuid { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? 检验日期 { get; set; }

    public string? 订单号 { get; set; }

    public string? 工序 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品尺寸 { get; set; }

    public double? 订单数量 { get; set; }

    public double? 抽检数 { get; set; }

    public double? 次品数 { get; set; }

    public string? 问题点 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }
}
