using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class S审批信息
{
    public string? 单据名 { get; set; }

    public string? 单据号 { get; set; }

    public bool? 经理审核 { get; set; }

    public string? 经理签名 { get; set; }

    public DateTime? 经理日期 { get; set; }

    public string? 经理意见 { get; set; }

    public bool? 总经理审核 { get; set; }

    public string? 总经理签名 { get; set; }

    public DateTime? 总经理日期 { get; set; }

    public string? 总经理意见 { get; set; }

    public int? 当前审批轮次 { get; set; }

    public string? 当前主审人 { get; set; }

    public string? 申请人 { get; set; }

    public DateTime? 申请日期 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public bool? 完成 { get; set; }

    public bool? 删除标识 { get; set; }

    public DateTime? 删除日期 { get; set; }

    public int Id { get; set; }

    public bool? 提交 { get; set; }

    public bool? 审批一级 { get; set; }

    public bool? 审批二级 { get; set; }

    public bool? 审批ok { get; set; }

    public string? 审批状态 { get; set; }
}
