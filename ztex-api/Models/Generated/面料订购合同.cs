using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 面料订购合同
{
    public string 合同号 { get; set; } = null!;

    public string? 订单号 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 交货时间 { get; set; }

    public string? 备注 { get; set; }

    public string? 供方编号 { get; set; }

    public string? 供方简称 { get; set; }

    public string? 供方名称 { get; set; }

    public string? 供方联系人 { get; set; }

    public string? 需方简称 { get; set; }

    public string? 需方联系人 { get; set; }

    public string? 部门编号 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员编号 { get; set; }

    public string? 业务员名称 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 审核ok { get; set; }

    public string? 经理签名 { get; set; }

    public DateTime? 经理日期 { get; set; }

    public string? 经理意见 { get; set; }

    public bool? 经理审核 { get; set; }

    public int Id { get; set; }
}
