using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class S审批窗体
{
    public string 窗体类名 { get; set; } = null!;

    public string? 单据表名 { get; set; }

    public string? 单据名称 { get; set; }

    public bool? 开启经理审批 { get; set; }

    public string? 经理级审批人 { get; set; }

    public bool? 开启总经理审批 { get; set; }

    public string? 总经理级审批人 { get; set; }

    public int Id { get; set; }
}
