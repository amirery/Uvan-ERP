using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 面料计划明细
{
    public string 计划号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? 工序 { get; set; }

    public string? 工厂简称 { get; set; }

    public string? Sku { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品类别 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 门幅 { get; set; }

    public string? 颜色 { get; set; }

    public string? 花型编号 { get; set; }

    public byte[]? 图片 { get; set; }

    public double? 坯布需用量 { get; set; }

    public double? 坯布实发 { get; set; }

    public double? 计划用量 { get; set; }

    /// <summary>
    /// 库存数量为做计划时所查的库存，非即时库存，不即时更新
    /// </summary>
    public double? 库存数量 { get; set; }

    /// <summary>
    /// 下单数量（产品数量）=计划用量-库存数量
    /// </summary>
    public double? 产品数量 { get; set; }

    public double? 进仓数 { get; set; }

    public double? 出仓数 { get; set; }

    public double? 余下库存 { get; set; }

    public string? 领用人 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }

    public DateOnly? 预计完成时间 { get; set; }

    public double? 含税单价 { get; set; }

    public bool? 已审 { get; set; }

    public string? 采购合同号 { get; set; }

    public string? 面料类型 { get; set; }

    public int? 生产传递单明细id { get; set; }

    public string? 数量单位 { get; set; }

    public string? 克重 { get; set; }

    public bool? 已下合同 { get; set; }

    public DateTime? 实际完成时间 { get; set; }

    public string? 订单号 { get; set; }

    public string? Mtuuid { get; set; }

    public double? 单耗 { get; set; }

    public string? 处理 { get; set; }

    public double? 订单数量 { get; set; }

    public string? 下推合同号 { get; set; }
}
