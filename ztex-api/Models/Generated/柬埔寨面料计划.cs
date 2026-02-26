using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 柬埔寨面料计划
{
    public string 面料名称 { get; set; } = null!;

    public string 颜色 { get; set; } = null!;

    public string? 订单号 { get; set; }

    public decimal? 计划数 { get; set; }

    public DateTime? 更新日期 { get; set; }

    public DateTime? 更新人 { get; set; }

    public string? 导入批次号 { get; set; }

    public string? Uuid { get; set; }

    public int Id { get; set; }
}
