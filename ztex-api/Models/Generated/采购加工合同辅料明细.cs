using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 采购加工合同辅料明细
{
    public string 合同号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? 订单号 { get; set; }

    public string? 描述 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public double? 应发数 { get; set; }

    public string? 数量单位 { get; set; }

    public double? 实发数1 { get; set; }

    public double? 实发数2 { get; set; }

    public double? 实发合计 { get; set; }

    public string? 发料人 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }
}
