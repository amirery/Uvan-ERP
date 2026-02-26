using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 采购加工合同view
{
    public string? 合同类型 { get; set; }

    public string 合同号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public DateTime? 制单日期 { get; set; }

    public string? 订单号 { get; set; }

    public string? 供方简称 { get; set; }

    public string? 品名简述 { get; set; }

    public double? 总数量 { get; set; }

    public double? 总金额 { get; set; }

    public DateTime? 交货日期 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 制单员名称 { get; set; }

    public int Id { get; set; }

    public string? 审批状态 { get; set; }

    public bool? 审批ok { get; set; }

    public bool? 打印 { get; set; }
}
