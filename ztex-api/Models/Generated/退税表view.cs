using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 退税表view
{
    public string 发票号 { get; set; } = null!;

    public DateTime? 登记日期 { get; set; }

    public string? 订单号 { get; set; }

    public string? 报关单号 { get; set; }

    public double? 发票金额 { get; set; }

    public double? 报关金额 { get; set; }

    public string? 报关品名 { get; set; }

    public double? 报关数量 { get; set; }

    public double? 退税比例 { get; set; }

    public double? 退税金额 { get; set; }

    public DateTime? 出口日期 { get; set; }

    public DateTime? 退税日期 { get; set; }

    public DateTime? 报单日期 { get; set; }

    public double? 报单金额 { get; set; }

    public string? 客户订单号 { get; set; }

    public string? 客户简称 { get; set; }

    public DateTime? 发票日期 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public bool? 退税确认 { get; set; }

    public DateTime? 到账日期 { get; set; }
}
