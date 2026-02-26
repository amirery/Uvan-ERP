using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 内外销合同view
{
    public string 类型 { get; set; } = null!;

    public string 合同号 { get; set; } = null!;

    public string? 订单号 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 品名简述 { get; set; }

    public double? 合计数量 { get; set; }

    public double? 合计金额 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 签审状态 { get; set; }
}
