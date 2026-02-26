using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 退税表
{
    public string 发票号 { get; set; } = null!;

    public DateTime? 登记日期 { get; set; }

    public string? 报关单号 { get; set; }

    public double? 退税比例 { get; set; }

    public double? 退税金额 { get; set; }

    public DateTime? 出口日期 { get; set; }

    public DateTime? 退税日期 { get; set; }

    public DateTime? 报单日期 { get; set; }

    public double? 报单金额 { get; set; }

    public string? 制单员 { get; set; }

    public string? 备注 { get; set; }

    public bool? 退税确认 { get; set; }

    public string? 确认单号 { get; set; }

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

    public string? 签审状态 { get; set; }
}
