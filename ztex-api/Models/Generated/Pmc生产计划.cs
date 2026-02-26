using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class Pmc生产计划
{
    public string? 订单号 { get; set; }

    public DateTime? 生产日期 { get; set; }

    public string? 类型 { get; set; }

    public double? 生产数量 { get; set; }

    public string? 填报人 { get; set; }

    public DateTime? 填报时间 { get; set; }

    public int Id { get; set; }
}
