using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 发票记录
{
    public string 流水号 { get; set; } = null!;

    public DateTime? 制单日期 { get; set; }

    public string 发票号码 { get; set; } = null!;

    public DateTime? 开票日期 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 客户名称 { get; set; }

    public string? 开票品名 { get; set; }

    public int? 税率 { get; set; }

    public double? 发票金额 { get; set; }

    public string? 开票单位 { get; set; }

    public string? 收票人 { get; set; }

    public string? 经办人 { get; set; }

    public string? 备注 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public int Id { get; set; }

    public bool? 提交 { get; set; }

    public bool? 经理审核 { get; set; }

    public bool? 总经理审核 { get; set; }

    public string? 订单号 { get; set; }

    public bool? 审批ok { get; set; }

    public string? 经理签名 { get; set; }

    public DateTime? 经理日期 { get; set; }

    public string? 经理意见 { get; set; }

    public string? 审批状态 { get; set; }

    public string? 签审状态 { get; set; }

    public bool? 完成 { get; set; }
}
