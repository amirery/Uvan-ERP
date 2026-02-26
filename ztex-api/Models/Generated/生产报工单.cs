using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 生产报工单
{
    public string 报工单号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 生产部门 { get; set; }

    public string? 关联订单号 { get; set; }

    public double? 报工总产量 { get; set; }

    public string? 报工产品名称 { get; set; }

    public string? 生产人员 { get; set; }

    public string? 制单人员 { get; set; }

    public string? 制单部门 { get; set; }

    public bool? 提交 { get; set; }

    public bool? 打印 { get; set; }

    public int Id { get; set; }

    public bool? 经理审核 { get; set; }

    public bool? 总经理审核 { get; set; }

    public string? 签审状态 { get; set; }

    public bool? 完成 { get; set; }
}
