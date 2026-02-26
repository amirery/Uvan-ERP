using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 付款记录
{
    public string 付款编号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string 账目类别 { get; set; } = null!;

    public string? 订单号 { get; set; }

    public string? 凭证号 { get; set; }

    public string? 摘要 { get; set; }

    public string? 实际收款人 { get; set; }

    public string? 结算单位 { get; set; }

    public string? 币别 { get; set; }

    public decimal? 金额 { get; set; }

    public string? 有否单据 { get; set; }

    public string? 款项类别 { get; set; }

    public string? 付款银行 { get; set; }

    public string? 付款人 { get; set; }

    public string? 付款方式 { get; set; }

    public string? 发票号码 { get; set; }

    public string? 对账标识 { get; set; }

    public string? 备注 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 提交 { get; set; }

    public string? 签审状态 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public int Id { get; set; }

    public bool? 完成 { get; set; }
}
