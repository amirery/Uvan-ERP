using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 报价成本明细
{
    public string? 物料编码 { get; set; }

    public int? 行号 { get; set; }

    public string? 大类 { get; set; }

    public string? 细类 { get; set; }

    public string? 项目 { get; set; }

    public string? 具体名称 { get; set; }

    public string? 计量单位 { get; set; }

    public double? 数量 { get; set; }

    public decimal? 单价 { get; set; }

    public decimal? 总金额 { get; set; }

    public int Id { get; set; }
}
