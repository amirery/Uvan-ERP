using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 开票记录
{
    public string 单据编号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 结算单位 { get; set; }

    public string? 开票单位 { get; set; }

    public string? 发票号码 { get; set; }

    public DateTime? 开票日期 { get; set; }

    public double? 开票金额 { get; set; }

    public string? 开票品名 { get; set; }

    public string? 对账标识 { get; set; }

    public string? 备注 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 锁定 { get; set; }

    public int Id { get; set; }

    public bool? 提交 { get; set; }

    public bool? 审批一级 { get; set; }

    public bool? 审批二级 { get; set; }

    public bool? 经理审核 { get; set; }

    public bool? 总经理审核 { get; set; }

    public double? 已付款金额 { get; set; }

    public double? 预付款 { get; set; }

    public bool? 已核销 { get; set; }

    public string? 订单号 { get; set; }

    public string? 签审状态 { get; set; }

    public string? 开票申请号 { get; set; }

    public bool? 完成 { get; set; }
}
