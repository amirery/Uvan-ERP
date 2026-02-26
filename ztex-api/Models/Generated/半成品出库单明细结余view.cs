using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 半成品出库单明细结余view
{
    public string Ckuuid { get; set; } = null!;

    public string? Htmxuuid { get; set; }

    public string 出库单号 { get; set; } = null!;

    public string? 序号 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 订单号 { get; set; }

    public string? 业务员 { get; set; }

    public string? 外发工厂 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 花型中文名称 { get; set; }

    public string? 颜色 { get; set; }

    public double? 数量 { get; set; }

    public double? 次品数量 { get; set; }

    public string? 数量单位 { get; set; }

    public double? 箱数 { get; set; }

    public double? 装箱数量 { get; set; }

    public double? 每箱数量 { get; set; }

    public double? 结算数量 { get; set; }

    public double? 含税单价 { get; set; }

    public double? 含税金额 { get; set; }

    public string? 存放区 { get; set; }

    public double? 重量 { get; set; }

    public double? 包装重量 { get; set; }

    public string? 纸箱尺寸 { get; set; }

    public string? 唛头 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }

    public string? 客户产品编号 { get; set; }

    public string? 产品条码 { get; set; }

    public string? 库位 { get; set; }

    public double? 出库数量 { get; set; }

    public double? 入库数量 { get; set; }

    public double 库存结余 { get; set; }
}
