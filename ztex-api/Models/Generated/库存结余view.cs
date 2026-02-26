using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 库存结余view
{
    public string 产品编号 { get; set; } = null!;

    public decimal? 库存结余 { get; set; }

    public decimal? 结余匹数 { get; set; }

    public decimal? 结余重量 { get; set; }
}
