using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 领款报销
{
    public string 报销单号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 摘要 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 领款单位 { get; set; }

    public string? 领款人 { get; set; }

    public string? 支付方式 { get; set; }

    public string? 支付银行 { get; set; }

    public string? 票据号 { get; set; }

    public string? 支付币别 { get; set; }

    public decimal? 支付金额 { get; set; }

    public DateTime? 实际付款时间 { get; set; }

    public bool? 是否收到发票 { get; set; }

    public DateTime? 收发票日期 { get; set; }

    public decimal? 发票金额 { get; set; }

    public string? 原始发票号码 { get; set; }

    public string? 经办人 { get; set; }

    public string? 备注 { get; set; }

    public string? 所属公司 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 录入员 { get; set; }

    public string? 使用人员 { get; set; }

    public bool? 经理审批 { get; set; }

    public string? 经理签名 { get; set; }

    public DateTime? 经理日期 { get; set; }

    public string? 经理意见 { get; set; }

    public bool? 总经理审批 { get; set; }

    public string? 总经理签名 { get; set; }

    public DateTime? 总经理日期 { get; set; }

    public string? 总经理意见 { get; set; }

    public bool? 打印 { get; set; }

    public int Id { get; set; }

    public string? 订单号 { get; set; }

    public string? 银行账号 { get; set; }

    public string? 合同号及用途 { get; set; }

    public string? 约定付款期 { get; set; }

    public bool? 是否已付 { get; set; }

    public bool? 提交 { get; set; }

    public bool? 财务审批 { get; set; }

    public string? 财务签名 { get; set; }

    public DateTime? 财务日期 { get; set; }

    public string? 财务意见 { get; set; }
}
