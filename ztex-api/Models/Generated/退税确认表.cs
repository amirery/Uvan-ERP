using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 退税确认表
{
    public string 确认单号 { get; set; } = null!;

    public DateTime? 制单日期 { get; set; }

    public DateTime? 到账日期 { get; set; }

    public double? 实际退税金额 { get; set; }

    public double? 免抵金额 { get; set; }

    public string? 相关订单号 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 使用人员 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 审批ok { get; set; }

    public int Id { get; set; }

    public bool? 提交 { get; set; }

    public bool? 审批一级 { get; set; }

    public bool? 审批二级 { get; set; }

    public bool? 经理审核 { get; set; }

    public bool? 总经理审核 { get; set; }

    public string? 签审状态 { get; set; }

    public bool? 完成 { get; set; }
}
