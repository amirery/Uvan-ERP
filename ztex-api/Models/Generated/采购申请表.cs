using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 采购申请表
{
    public string Uuid { get; set; } = null!;

    public DateTime? 申请日期 { get; set; }

    public string? 申请部门 { get; set; }

    public string? 申请人 { get; set; }

    public string? 采购完成时间 { get; set; }

    public string? 订单号 { get; set; }

    public string? 客户简称 { get; set; }

    public bool? 组长审核 { get; set; }

    public string? 组长审核意见 { get; set; }

    public string? 组长签名 { get; set; }

    public DateTime? 组长审核日期 { get; set; }

    public bool? 总经理审核 { get; set; }

    public string? 总经理审核意见 { get; set; }

    public string? 总经理签名 { get; set; }

    public DateTime? 总经理审核日期 { get; set; }

    public bool? 采购主管审核 { get; set; }

    public string? 采购主管审核意见 { get; set; }

    public string? 采购主管签名 { get; set; }

    public DateTime? 采购主管审核日期 { get; set; }

    public string? 采购周期 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public bool? 提交 { get; set; }

    public int Id { get; set; }

    public bool? 经理审核 { get; set; }

    public string? 签审状态 { get; set; }

    public bool? 完成 { get; set; }
}
