using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 成品入库单明细结余view
{
    public string Rkuuid { get; set; } = null!;

    public string 单据号 { get; set; } = null!;

    public string? 序号 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 订单号 { get; set; }

    public string? 流转码 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品条码 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 花型中文名称 { get; set; }

    public string? 颜色 { get; set; }

    public string? 数量单位 { get; set; }

    public string? 存放区 { get; set; }

    public double? 装箱数量 { get; set; }

    public double? 每箱数量 { get; set; }

    public double? 箱数 { get; set; }

    public double? 入库数量 { get; set; }

    public double? 出库数量 { get; set; }

    public double 库存结余 { get; set; }

    public int Id { get; set; }
}
