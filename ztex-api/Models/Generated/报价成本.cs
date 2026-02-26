using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 报价成本
{
    public string? 物料编码 { get; set; }

    public string? 产品编码 { get; set; }

    public string? 产品名称 { get; set; }

    public decimal? 料工金额 { get; set; }

    public decimal? 间接费用 { get; set; }

    public decimal? 销售费用 { get; set; }

    public decimal? 合计成本 { get; set; }

    public double? 付佣率 { get; set; }

    public double? 利润率 { get; set; }

    public decimal? 出口报价 { get; set; }

    public string? 部门编号 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员编号 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 使用人员 { get; set; }

    public DateTime? 录入日期 { get; set; }

    public bool? 打印 { get; set; }

    public int Id { get; set; }
}
