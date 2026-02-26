using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 其他应付记录
{
    public string 单据编号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 结算单位 { get; set; }

    public string? 订单号 { get; set; }

    public string? 费用名称 { get; set; }

    public double? 匹数 { get; set; }

    public double? 数量 { get; set; }

    public double? 单价 { get; set; }

    public double? 费用金额 { get; set; }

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

    public string? 签审状态 { get; set; }

    public bool? 完成 { get; set; }
}
