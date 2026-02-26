using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 采购申请表明细
{
    public string Uuid { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 数量 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }
}
