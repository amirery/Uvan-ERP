using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 验货报告
{
    public string 验货单号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 订单号 { get; set; }

    public string? 验货人员 { get; set; }

    public string? 业务员 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 公司抬头 { get; set; }

    public string? 备注 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 锁定 { get; set; }

    public int Id { get; set; }

    public bool? 提交 { get; set; }

    public bool? 经理审核 { get; set; }

    public bool? 总经理审核 { get; set; }

    public string? 状态 { get; set; }
}
