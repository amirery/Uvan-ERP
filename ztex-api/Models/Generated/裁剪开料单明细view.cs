using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 裁剪开料单明细view
{
    public string? 订单号 { get; set; }

    public string? 组号 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 产品名称 { get; set; }

    public string 开料单号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public int? Ctdmxid { get; set; }

    public string? 产品编号 { get; set; }

    public string? 客户产品编号 { get; set; }

    public string? 花型中文名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 裁剪尺寸 { get; set; }

    public double? 订单数 { get; set; }

    public double? 单位用料 { get; set; }

    public double? 裁剪开单数 { get; set; }

    public double? 计划用料 { get; set; }

    public double? 实际裁剪数 { get; set; }

    public double? 实际理论用料 { get; set; }

    public double? 实际拖料 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }

    public double? 累计裁剪开单数 { get; set; }

    public double? 累计实际裁剪数 { get; set; }

    public string? 签审状态 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }
}
