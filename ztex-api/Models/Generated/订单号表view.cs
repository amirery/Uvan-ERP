using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 订单号表view
{
    public string 订单号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 客户订单号 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 数量 { get; set; }

    public string? 目的港 { get; set; }

    public DateTime? 下单日期 { get; set; }

    public DateTime? 工厂交期 { get; set; }

    public string? 船期 { get; set; }

    public string? 加工单位 { get; set; }

    public string? 操作人 { get; set; }

    public string? 业务员名称 { get; set; }

    public bool? 完成 { get; set; }

    public bool? 工厂已完成 { get; set; }

    public decimal? 销售金额 { get; set; }

    public string? 理单人员 { get; set; }

    public DateTime? 统计开始日 { get; set; }

    public DateTime? 统计结束日 { get; set; }

    public string? 使用人员 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 所属公司 { get; set; }

    public DateTime? 更新日期 { get; set; }

    public string? 更新人 { get; set; }
}
