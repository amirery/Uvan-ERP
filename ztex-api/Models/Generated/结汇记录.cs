using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 结汇记录
{
    public string 收款编号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 原始单据号 { get; set; }

    public string? 凭证号 { get; set; }

    public string? 订单号 { get; set; }

    public string? 外币币别 { get; set; }

    public string? 外销发票号 { get; set; }

    public decimal? 发票金额 { get; set; }

    public string? 外销合同号 { get; set; }

    public decimal? 合同金额 { get; set; }

    public string? 客户编号 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 客户名称 { get; set; }

    public string? 收款类型 { get; set; }

    public string? 款项项目 { get; set; }

    public decimal? 美金金额 { get; set; }

    public decimal? 扣费 { get; set; }

    public double? 美金汇率 { get; set; }

    public DateTime? 结汇日期 { get; set; }

    public decimal? 人民币金额 { get; set; }

    public string? 备注 { get; set; }

    public string? 业务员编号 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 部门编号 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 录入员 { get; set; }

    public string? 收款人 { get; set; }

    public string? 收款银行 { get; set; }

    public int Id { get; set; }

    public double? 扣款收入 { get; set; }

    public double? 补贴收入 { get; set; }

    public double? 退税金额 { get; set; }

    public decimal? 收汇差额 { get; set; }

    public bool? 锁定 { get; set; }

    public string? 收款特殊说明 { get; set; }

    public bool? 审批ok { get; set; }

    public string? 经理签名 { get; set; }

    public DateTime? 经理日期 { get; set; }

    public string? 经理意见 { get; set; }

    public bool? 经理审核 { get; set; }

    public string? 审批状态 { get; set; }

    public bool? 提交 { get; set; }

    public string? 签审状态 { get; set; }

    public bool? 完成 { get; set; }

    public bool? 已记账 { get; set; }

    public string? 记账收款编号 { get; set; }

    public double? 客户扣款 { get; set; }
}
