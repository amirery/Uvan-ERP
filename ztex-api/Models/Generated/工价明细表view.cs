using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 工价明细表view
{
    public string? 订单号 { get; set; }

    public string 工价单号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string 手工序号 { get; set; } = null!;

    public string? 产品名称 { get; set; }

    public string? 统计品名 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 工序 { get; set; }

    public double? 工价 { get; set; }

    public DateTime? 最新修改日期 { get; set; }

    public string? 最新修改人员 { get; set; }

    public int Id { get; set; }
}
