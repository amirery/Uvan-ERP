using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 辅料计划明细
{
    public string 计划号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? 供应商 { get; set; }

    public string? 辅料大类 { get; set; }

    public string? 产品类别 { get; set; }

    public string? Sku { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 外型尺寸 { get; set; }

    public string? 颜色 { get; set; }

    public string? 克重 { get; set; }

    public byte[]? 图片 { get; set; }

    public double? 件数 { get; set; }

    public double? 下单总数量 { get; set; }

    public double? 实际进仓数量 { get; set; }

    public string? 数量单位 { get; set; }

    public string? 领用人 { get; set; }

    public string? 领出日期 { get; set; }

    public double? 实际出仓数量 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }

    public DateOnly? 预计完成时间 { get; set; }

    public double? 含税单价 { get; set; }

    public bool? 已审 { get; set; }

    public string? 采购合同号 { get; set; }

    public string? 订单号 { get; set; }

    public DateTime? 实际完成时间 { get; set; }

    public string? Mtuuid { get; set; }

    public double? 单耗 { get; set; }

    public string? 处理 { get; set; }

    public double? 订单数量 { get; set; }

    public string? 下推合同号 { get; set; }

    public string? 材质 { get; set; }
}
