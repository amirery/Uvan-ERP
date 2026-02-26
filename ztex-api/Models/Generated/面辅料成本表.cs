using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 面辅料成本表
{
    public string 类型 { get; set; } = null!;

    public int? 序号 { get; set; }

    public string? 订单号 { get; set; }

    public string? 品名 { get; set; }

    public string? 规格 { get; set; }

    public decimal? 匹数 { get; set; }

    public decimal? 数量 { get; set; }

    public decimal? 单价 { get; set; }

    public decimal? 金额 { get; set; }

    public string? 备注 { get; set; }

    public string? 新建人 { get; set; }

    public string? 编辑人 { get; set; }

    public int Id { get; set; }
}
