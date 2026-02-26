using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 定制订单
{
    public string 定制订单号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 公司抬头 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 订单号 { get; set; }

    public string? 客户订单号 { get; set; }

    public string? 下单人 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品尺寸 { get; set; }

    public string? 总数量 { get; set; }

    public DateTime? 下单日期 { get; set; }

    public DateTime? 发货日期 { get; set; }

    public string? 备注 { get; set; }

    public string? 部门编号 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员编号 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 使用人员 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 提交 { get; set; }

    public bool? 审批ok { get; set; }

    public bool? 经理审核 { get; set; }

    public string? 经理签名 { get; set; }

    public DateTime? 经理日期 { get; set; }

    public string? 经理意见 { get; set; }

    public bool? 审批一级 { get; set; }

    public bool? 审批二级 { get; set; }

    public bool? 总经理审核 { get; set; }

    public string? 签审状态 { get; set; }

    public int Id { get; set; }

    public bool? 完成 { get; set; }
}
