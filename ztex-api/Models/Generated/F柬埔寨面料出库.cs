using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class F柬埔寨面料出库
{
    public string Uuid { get; set; } = null!;

    public string? 面料名称 { get; set; }

    public string? 颜色 { get; set; }

    public string? 订单号 { get; set; }

    public DateTime? 出库日期 { get; set; }

    public decimal? 出库数量 { get; set; }

    public string? 出库人 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }
}
