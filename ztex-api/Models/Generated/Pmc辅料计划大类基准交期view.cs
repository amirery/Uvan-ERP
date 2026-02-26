using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class Pmc辅料计划大类基准交期view
{
    public string? 订单号 { get; set; }

    public string 辅料大类 { get; set; } = null!;

    public DateOnly? 基准交期 { get; set; }
}
