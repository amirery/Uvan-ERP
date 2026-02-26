using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 工价主表view
{
    public string 工价单号 { get; set; } = null!;

    public string? 订单号 { get; set; }

    public DateTime? 制单日期 { get; set; }

    public string? 部门编号 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员编号 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 使用人员 { get; set; }

    public DateTime? 最新修改日期 { get; set; }

    public bool? 完成 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 作废 { get; set; }

    public int Id { get; set; }

    public bool? 提交 { get; set; }

    public bool? 审批一级 { get; set; }

    public bool? 审批二级 { get; set; }

    public string? 客户订单号 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 产品名称 { get; set; }

    public DateTime? 工厂交期 { get; set; }

    public string? 操作人 { get; set; }

    public DateTime? 下单日期 { get; set; }

    public string? 数量 { get; set; }

    public string? 加工单位 { get; set; }
}
