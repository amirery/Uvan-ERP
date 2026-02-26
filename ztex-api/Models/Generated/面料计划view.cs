using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 面料计划view
{
    public string 计划号 { get; set; } = null!;

    public string? 订单号 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public bool? 审批ok { get; set; }

    public bool? 提交 { get; set; }

    public string? 签审状态 { get; set; }

    public string? 客户订单号 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 产品名称 { get; set; }

    public DateTime? 工厂交期 { get; set; }

    public string? 操作人 { get; set; }

    public DateTime? 下单日期 { get; set; }

    public string? 数量 { get; set; }

    public string? 加工单位 { get; set; }

    public string? 审批状态 { get; set; }

    public bool? 审批一级 { get; set; }

    public bool? 审批二级 { get; set; }

    public bool? 完成 { get; set; }
}
