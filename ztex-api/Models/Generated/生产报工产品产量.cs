using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 生产报工产品产量
{
    public string Uuid { get; set; } = null!;

    public string 员工姓名 { get; set; } = null!;

    public string? 报工单号 { get; set; }

    public double? 产量 { get; set; }

    public int? Id { get; set; }
}
