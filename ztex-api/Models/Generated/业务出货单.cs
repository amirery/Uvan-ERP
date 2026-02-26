using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 业务出货单
{
    public string? 批次码 { get; set; }

    public string? 序号 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 规格 { get; set; }

    public double? 下单数量 { get; set; }

    public double? 整箱数 { get; set; }

    public double? 装箱数 { get; set; }

    public string? 箱号 { get; set; }

    public double? 箱重 { get; set; }

    public double? 总重量 { get; set; }

    public string? 订单号 { get; set; }

    public bool? 匹配状态 { get; set; }

    public string? 流转码 { get; set; }

    public string? 发货库位 { get; set; }

    public double? 现有库存箱数 { get; set; }

    public double? 现有库存数量 { get; set; }

    public double? 发货箱数 { get; set; }

    public double? 发货数量 { get; set; }

    public string? 备注 { get; set; }

    public string? 文件名称 { get; set; }

    public bool? 已出库 { get; set; }

    public string? 出库单号 { get; set; }

    public string? Ckuuid { get; set; }

    public int Id { get; set; }
}
