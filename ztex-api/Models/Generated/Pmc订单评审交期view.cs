using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class Pmc订单评审交期view
{
    public string 订单号 { get; set; } = null!;

    public string? 客户名称 { get; set; }

    public string? 产品类别 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 产品名称 { get; set; }

    public double? 订单数量 { get; set; }

    public string? 数量 { get; set; }

    public DateTime? 工厂交期 { get; set; }

    public DateOnly? 评审交期 { get; set; }

    public string? 工厂 { get; set; }

    public string? 瓶颈工序 { get; set; }

    public double? 生产st { get; set; }

    public bool? 完成 { get; set; }
}
