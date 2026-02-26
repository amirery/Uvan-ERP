using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 生产传递单定额单
{
    public string 生产传递单号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 数量单位 { get; set; }

    public string? 门幅 { get; set; }

    public string? 定额数 { get; set; }

    public string? 克重 { get; set; }

    public string? 单价 { get; set; }

    public string? 预计进货日期 { get; set; }

    public string? 供应商 { get; set; }

    public string? 实发数 { get; set; }

    public string? 定额备注 { get; set; }

    public string? 实际到货日期 { get; set; }

    public string? 实际进仓数量 { get; set; }

    public string? 实际出仓数量 { get; set; }

    public string? 领用人 { get; set; }

    public string? 领用日期 { get; set; }

    public int Id { get; set; }

    public string? 客户产品编号 { get; set; }
}
