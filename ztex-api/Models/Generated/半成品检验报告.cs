using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 半成品检验报告
{
    public string Uuid { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 检验员 { get; set; }

    public string? 订单号 { get; set; }

    public string? 半成品 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public bool? 提交 { get; set; }

    public string? 提交对象 { get; set; }

    public int Id { get; set; }

    public bool? 经理审核 { get; set; }

    public bool? 总经理审核 { get; set; }

    public string? 签审状态 { get; set; }

    public bool? 完成 { get; set; }
}
