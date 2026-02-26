using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 客户工厂询价明细
{
    public string? 客户询价单号 { get; set; }

    public string 工厂询价单号 { get; set; } = null!;

    public DateTime? 询价日期 { get; set; }

    public string? 工厂简称 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public double? 工厂询价 { get; set; }

    public int? 客户询价id { get; set; }

    public bool? 确认 { get; set; }

    public string? 备注 { get; set; }

    public bool? 是否询厂 { get; set; }

    public int Id { get; set; }
}
