using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 发货单明细view
{
    public string 发货单号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 订单号 { get; set; }

    public string? 产品条码 { get; set; }

    public string? 花型中文名称 { get; set; }

    public string? 产品规格 { get; set; }

    public double? 装箱数量 { get; set; }

    public double? 箱数 { get; set; }

    public double? 数量 { get; set; }

    public double? 箱重 { get; set; }

    public double? 总箱重 { get; set; }

    public double? 单价 { get; set; }

    public double? 金额 { get; set; }

    public string? 箱规 { get; set; }

    public double? 体积 { get; set; }

    public DateTime? 出货日期 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 制单员名称 { get; set; }

    public bool? 提交 { get; set; }

    public string? 签审状态 { get; set; }

    public bool? 完成 { get; set; }

    public int Id { get; set; }
}
