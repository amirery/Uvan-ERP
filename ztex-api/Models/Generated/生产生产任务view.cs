using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 生产生产任务view
{
    public string? Uuid { get; set; }

    public string 序号 { get; set; } = null!;

    public string? 订单号 { get; set; }

    public string? 生产工厂 { get; set; }

    public string? 生产工序 { get; set; }

    public string 生产传递单号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string 产品编号 { get; set; } = null!;

    public string? 产品条码 { get; set; }

    public string? 裁剪尺寸 { get; set; }

    public string? 产品款式 { get; set; }

    public string? 中文名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 花型中文名称 { get; set; }

    public string? 颜色 { get; set; }

    public string? 面布颜色 { get; set; }

    public string? 拼接颜色 { get; set; }

    public string? 大扣颜色 { get; set; }

    public string? 门幅 { get; set; }

    public string? 克重 { get; set; }

    public double? 数量 { get; set; }

    public double? 生产数量 { get; set; }

    public string? 数量单位 { get; set; }

    public double? 单箱数 { get; set; }

    public int? 每包数量 { get; set; }

    public double? 包数 { get; set; }

    public int? 条码数 { get; set; }

    public int? 打印数 { get; set; }

    public string? 下单人 { get; set; }

    public DateTime? 工厂交货日期 { get; set; }

    public string? 已扫码工序 { get; set; }

    public int Id { get; set; }
}
