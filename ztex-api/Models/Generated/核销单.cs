using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 核销单
{
    public string 核销单号 { get; set; } = null!;

    public DateTime? 买入日期 { get; set; }

    public string? 发票号 { get; set; }

    public string? 核销单抬头 { get; set; }

    public DateTime? 领用日期 { get; set; }

    public bool? 使用情况 { get; set; }

    public bool? 是否退回 { get; set; }

    public bool? 是否核销 { get; set; }

    public bool? 是否退税 { get; set; }

    public string? 国家 { get; set; }

    public string? 货物名称 { get; set; }

    public decimal? 金额 { get; set; }

    public decimal? 人民币金额 { get; set; }

    public string? 报关单号 { get; set; }

    public DateTime? 报关日期 { get; set; }

    public decimal? 报关金额 { get; set; }

    public string? 货代公司 { get; set; }

    public string? 出口口岸 { get; set; }

    public decimal? 出口金额 { get; set; }

    public DateTime? 退回日期 { get; set; }

    public string? 退回人 { get; set; }

    public decimal? 核销金额 { get; set; }

    public DateTime? 核销日期 { get; set; }

    public DateTime? 申报日期 { get; set; }

    public string? 申报状态 { get; set; }

    public string? 水单申报号 { get; set; }

    public decimal? 应退税金额 { get; set; }

    public decimal? 退税金额 { get; set; }

    public DateTime? 退税日期 { get; set; }

    public string? 操作员代码 { get; set; }

    public string? 操作员名称 { get; set; }

    public string? 业务员代码 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 部门代码 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 买入人 { get; set; }

    public int Id { get; set; }

    public bool? 是否作废 { get; set; }

    public string? 备注 { get; set; }

    public bool? 删除 { get; set; }

    public string? 抬头简称 { get; set; }

    public DateTime? 发票日期 { get; set; }

    public string? 客户简称 { get; set; }
}
