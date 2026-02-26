using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class F单据审批人
{
    public string? 序号 { get; set; }

    public string 单据主表名 { get; set; } = null!;

    public string? 第一审批人 { get; set; }

    public string? 第二审批人 { get; set; }

    public bool? 开启审核 { get; set; }

    public int Id { get; set; }
}
