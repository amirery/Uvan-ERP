using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 库存汇总表
{
    public string 标识码 { get; set; } = null!;

    public string? 仓库 { get; set; }

    public string? 工厂简称 { get; set; }

    public string? 工序 { get; set; }

    public bool? 库存 { get; set; }

    public string? 产品类型 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 门幅 { get; set; }

    public string? 码尺 { get; set; }

    public string? 颜色 { get; set; }

    public string? 备注 { get; set; }

    public double? 期初匹数 { get; set; }

    public double? 期初数量 { get; set; }

    public double? 期初金额 { get; set; }

    public double? 入库匹数 { get; set; }

    public double? 入库数量 { get; set; }

    public double? 入库金额 { get; set; }

    public double? 出库匹数 { get; set; }

    public double? 出库数量 { get; set; }

    public double? 出库金额 { get; set; }

    public double? 期末匹数 { get; set; }

    public double? 期末数量 { get; set; }

    public double? 期末金额 { get; set; }

    public int Id { get; set; }
}
