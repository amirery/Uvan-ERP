using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 电放申请表
{
    public string Uuid { get; set; } = null!;

    public DateTime? 申请日期 { get; set; }

    public string? 发票号 { get; set; }

    public string? 订单号 { get; set; }

    public string? 关联订单号 { get; set; }

    public string? 业务员 { get; set; }

    public string? 客户简称 { get; set; }

    public DateTime? 船期 { get; set; }

    public string? 发票金额 { get; set; }

    public bool? 是否放单 { get; set; }

    public bool? 是否电放 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 订单数量 { get; set; }

    public string? 货款情况 { get; set; }

    public bool? 审批 { get; set; }

    public string? 审批意见 { get; set; }

    public string? 审批人 { get; set; }

    public DateTime? 审批日期 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public int Id { get; set; }

    public bool? 提交 { get; set; }

    public bool? 经理审核 { get; set; }

    public bool? 总经理审核 { get; set; }

    public bool? 审批ok { get; set; }

    public string? 经理签名 { get; set; }

    public DateTime? 经理日期 { get; set; }

    public string? 经理意见 { get; set; }

    public string? 审批状态 { get; set; }

    public string? 签审状态 { get; set; }

    public bool? 完成 { get; set; }
}
