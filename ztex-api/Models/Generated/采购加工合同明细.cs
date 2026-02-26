using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 采购加工合同明细
{
    public string 合同号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? Sku { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 产品类别 { get; set; }

    public string? 门幅 { get; set; }

    public string? 颜色 { get; set; }

    public string? 花型编号 { get; set; }

    public byte[]? 花型图片 { get; set; }

    public string? 外型尺寸 { get; set; }

    public double? 数量 { get; set; }

    public string? 数量单位 { get; set; }

    public string? 计价方式 { get; set; }

    public double? 含税单价 { get; set; }

    public double? 含税金额 { get; set; }

    public string? 交货时间 { get; set; }

    public string? 备注 { get; set; }

    public string? 图片备注 { get; set; }

    public int? FromId { get; set; }

    public int Id { get; set; }

    public int? 生产传递单明细id { get; set; }

    public double? 坯布需用量 { get; set; }

    public string? 克重 { get; set; }

    public double? 入库数量 { get; set; }

    public double? 损耗 { get; set; }

    public double? 损耗率 { get; set; }

    public double? 预估损耗率 { get; set; }

    public double? 坯布数量 { get; set; }

    public double? 单件耗料 { get; set; }

    public string? 材质 { get; set; }

    public string? 种类 { get; set; }

    public string? 品牌 { get; set; }

    public string? 商品描述 { get; set; }

    public string? 工序 { get; set; }

    public string? 工艺流水号 { get; set; }

    public string? 加工类型 { get; set; }

    public string? 平方单价 { get; set; }

    public string? Htmxuuid { get; set; }

    public string? 订单号 { get; set; }

    public string? 历史价格 { get; set; }
}
