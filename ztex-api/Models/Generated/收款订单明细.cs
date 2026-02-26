using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 收款订单明细
{
    public string 收款编号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? 订单号 { get; set; }

    public decimal? 金额 { get; set; }

    public string? 摘要 { get; set; }

    public int Id { get; set; }
}
