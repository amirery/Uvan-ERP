using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 库存流水表view
{
    public string 类型 { get; set; } = null!;

    public string? 入库单号 { get; set; }

    public string? 出库单号 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 仓库 { get; set; }

    public string? 订单号 { get; set; }

    public string? 工厂简称 { get; set; }

    public string 客户类型 { get; set; } = null!;

    public string? 产品类型 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public double? 匹数 { get; set; }

    public string? 门幅 { get; set; }

    public double? 码尺 { get; set; }

    public string? 颜色 { get; set; }

    public string? 外型尺寸 { get; set; }

    public string? 客户产品编号 { get; set; }

    public string? 花型中文名称 { get; set; }

    public double? 进库数 { get; set; }

    public double? 次品数量 { get; set; }

    public double? 出库数 { get; set; }

    public double? 含税单价 { get; set; }

    public double? 含税金额 { get; set; }

    public string? 数量单位 { get; set; }

    public string? 产品类别 { get; set; }

    public int Mxid { get; set; }

    public string? 工序 { get; set; }

    public string? 备注 { get; set; }

    public int 方向 { get; set; }

    public bool 库存 { get; set; }
}
