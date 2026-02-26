using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 销售合同明细view
{
    public string? 合同号 { get; set; }

    public string 序号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 订单号 { get; set; }

    public string? 买方简称 { get; set; }

    public string? 买方名称 { get; set; }

    public DateTime? 交货日期 { get; set; }

    public string? 销售平台 { get; set; }

    public string? 业务员 { get; set; }

    public string? 签订地址 { get; set; }

    public string? 产品条码 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 颜色 { get; set; }

    public string? 数量单位 { get; set; }

    public double? 数量 { get; set; }

    public double 已出数量 { get; set; }

    public double 结余数量 { get; set; }

    public double? 装箱数量 { get; set; }

    public double? 箱规 { get; set; }

    public double? 单价 { get; set; }

    public double? 金额 { get; set; }

    public string? 备注 { get; set; }

    public string? Htmxuuid { get; set; }

    public int Mxid { get; set; }

    public int Id { get; set; }

    public string? 流转码 { get; set; }

    public string? 业务员名称 { get; set; }
}
