using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 收付款记录view
{
    public int 方向 { get; set; }

    public string 单据编号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string 账目类别 { get; set; } = null!;

    public string? 订单号 { get; set; }

    public string? 摘要 { get; set; }

    public string? 币别 { get; set; }

    public decimal? 金额 { get; set; }

    public string? 账户抬头 { get; set; }

    public string? 银行名称 { get; set; }

    public string? 款项类别 { get; set; }

    public string? 结算单位 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 提交 { get; set; }

    public string? 签审状态 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public int Id { get; set; }
}
