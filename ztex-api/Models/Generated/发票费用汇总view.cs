using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 发票费用汇总view
{
    public string 发票号 { get; set; } = null!;

    public DateTime? 发票日期 { get; set; }

    public string? 订单号 { get; set; }

    public string? 客户订单号 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 成交条件 { get; set; }

    public string? 货代名称 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 制单员名称 { get; set; }

    public int Id { get; set; }

    public double? 费用总金额 { get; set; }

    public string 输入状态 { get; set; } = null!;
}
