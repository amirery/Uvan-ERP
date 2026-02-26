using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 辅料计划主表view
{
    public string 计划号 { get; set; } = null!;

    public string? 订单号 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 审批ok { get; set; }

    public string? 经理签名 { get; set; }

    public DateTime? 经理日期 { get; set; }

    public string? 经理意见 { get; set; }

    public bool? 经理审核 { get; set; }

    public string? 审批状态 { get; set; }

    public bool? 审批一级 { get; set; }

    public bool? 审批二级 { get; set; }

    public string? 备注 { get; set; }

    public string? 客户订单号 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 产品名称 { get; set; }

    public DateTime? 工厂交期 { get; set; }

    public string? 操作人 { get; set; }

    public DateTime? 下单日期 { get; set; }

    public string? 数量 { get; set; }

    public string? 加工单位 { get; set; }

    public bool? 提交 { get; set; }

    public string? 签审状态 { get; set; }
}
