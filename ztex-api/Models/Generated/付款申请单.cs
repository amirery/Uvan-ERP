using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 付款申请单
{
    public string 申请单号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 订单号 { get; set; }

    public string? 款项内容 { get; set; }

    /// <summary>
    /// 默认为“RMB”
    /// </summary>
    public string? 币别 { get; set; }

    public double? 金额 { get; set; }

    public string? 申请事由 { get; set; }

    public string? 付款方式 { get; set; }

    public string? 报销凭证 { get; set; }

    public DateTime? 约定付款期 { get; set; }

    public string? 收款单位 { get; set; }

    public string? 收款银行 { get; set; }

    public string? 收款账号 { get; set; }

    public string? 申请人 { get; set; }

    public string? 经办人 { get; set; }

    public bool? 是否已付 { get; set; }

    public DateTime? 实际付款时间 { get; set; }

    public string? 备注 { get; set; }

    public bool? 提交 { get; set; }

    public string? 签审状态 { get; set; }

    public string? 所属公司 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public bool? 打印 { get; set; }

    public int Id { get; set; }

    public string? 付款人 { get; set; }

    public string? 付款银行 { get; set; }

    public bool? 记账 { get; set; }

    public string? 付款编号 { get; set; }

    public string? 发票号 { get; set; }

    public string? 实际付款备注 { get; set; }

    public string? 类型 { get; set; }

    public DateTime? 更新时间 { get; set; }

    public string? 服务器地区 { get; set; }
}
