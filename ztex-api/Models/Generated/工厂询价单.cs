using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 工厂询价单
{
    public string 询价单号 { get; set; } = null!;

    public DateTime? 询价日期 { get; set; }

    public string? 订单号 { get; set; }

    public string? 客户询价单号 { get; set; }

    public string? 单位抬头 { get; set; }

    public string? 客户编号 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 客户名称 { get; set; }

    public string? 客户电话 { get; set; }

    public string? 客户传真 { get; set; }

    public string? 客户联系人 { get; set; }

    public string? 城市 { get; set; }

    public string? 价格条款 { get; set; }

    public string? 币别 { get; set; }

    public string? 备注 { get; set; }

    public string? 部门编号 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员编号 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 使用人员 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 作废 { get; set; }

    public int Id { get; set; }

    public bool? 提交 { get; set; }

    public bool? 审批一级 { get; set; }

    public bool? 审批二级 { get; set; }

    public bool? 经理审核 { get; set; }

    public bool? 总经理审核 { get; set; }

    public bool? 审批ok { get; set; }

    public string? 经理签名 { get; set; }

    public DateTime? 经理日期 { get; set; }

    public string? 经理意见 { get; set; }

    public string? 审批状态 { get; set; }
}
