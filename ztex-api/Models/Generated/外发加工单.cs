using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 外发加工单
{
    public string 加工单号 { get; set; } = null!;

    public DateTime? 交货日期 { get; set; }

    public DateTime? 领货日期 { get; set; }

    public string? 订单号 { get; set; }

    public string? 加工单位编号 { get; set; }

    public string? 加工单位简称 { get; set; }

    public string? 加工单位 { get; set; }

    public string? 外发负责人 { get; set; }

    public string? 备注 { get; set; }

    public string? 部门编号 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员编号 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 使用人员 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 审批ok { get; set; }

    public bool? 经理审核 { get; set; }

    public string? 经理签名 { get; set; }

    public DateTime? 经理日期 { get; set; }

    public string? 经理意见 { get; set; }

    public int Id { get; set; }

    public bool? 提交 { get; set; }

    public string? 签审状态 { get; set; }

    public bool? 完成 { get; set; }
}
