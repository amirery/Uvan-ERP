using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class AmzSku
{
    public string Fnsku { get; set; } = null!;

    public string? Sku { get; set; }

    public string? 产品中文名称 { get; set; }

    public string? 尺寸 { get; set; }

    public string? 面部颜色 { get; set; }

    public string? 拼接颜色 { get; set; }

    public string? 大扣颜色 { get; set; }

    public int? 装箱数 { get; set; }

    public decimal? 不含税单价 { get; set; }

    public int? 扣眼数量 { get; set; }

    public string? 备注 { get; set; }

    public string? Asin { get; set; }

    public string? Sheet名称 { get; set; }

    public DateTime? 更新时间 { get; set; }

    public DateTime? 新建时间 { get; set; }

    public string? 更新人 { get; set; }

    public string? 新建人 { get; set; }

    public int Id { get; set; }
}
