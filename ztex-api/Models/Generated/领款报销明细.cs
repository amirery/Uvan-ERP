using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 领款报销明细
{
    public string 报销单号 { get; set; } = null!;

    public string? 序号 { get; set; }

    public string? 项目 { get; set; }

    public decimal? 金额 { get; set; }

    public string? 说明 { get; set; }

    public int Id { get; set; }
}
