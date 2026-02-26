using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 信用证条款view
{
    public string 发票号 { get; set; } = null!;

    public string? 订单号 { get; set; }

    public string? 客户订单号 { get; set; }

    public DateTime? 发票日期 { get; set; }

    public DateTime? 预计收款日期 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 货代名称 { get; set; }

    public string? 成交条件 { get; set; }

    public string? 贸易国别 { get; set; }

    public string? 品名简述 { get; set; }

    public string? 币制 { get; set; }

    public double? 发票数量 { get; set; }

    public double? 发票金额 { get; set; }

    public double? 报关数量 { get; set; }

    public double? 报关金额 { get; set; }

    public DateTime? 装运期 { get; set; }

    public string? 目的港 { get; set; }

    public DateTime? 提单日期 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 制单部门名称 { get; set; }

    public string? 制单员名称 { get; set; }

    public bool? 锁定 { get; set; }

    public string? 合同号 { get; set; }

    public DateTime? 开船日期 { get; set; }

    public string? 报关人 { get; set; }

    public string? 单证抬头 { get; set; }

    public double? 报关总金额 { get; set; }

    public double? 退税金额 { get; set; }
}
