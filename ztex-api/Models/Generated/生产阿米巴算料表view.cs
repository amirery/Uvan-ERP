using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 生产阿米巴算料表view
{
    public string Uuid { get; set; } = null!;

    public string? 格式类型 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 订单号 { get; set; }

    public string? 序号 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 花型中文名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 颜色 { get; set; }

    public string? 面布颜色 { get; set; }

    public string? 拼接颜色 { get; set; }

    public string? 大扣颜色 { get; set; }

    public double? 数量 { get; set; }

    public string? 数量单位 { get; set; }

    public double? 面料单价 { get; set; }

    public double? 面料用料 { get; set; }

    public double? 面料总成本 { get; set; }

    public double? 扣眼数量 { get; set; }

    public double? 铅线数量 { get; set; }

    public double? 挂钩数量 { get; set; }

    public double? 袋子数量 { get; set; }

    public double? 彩卡数量 { get; set; }

    public double? 纸箱数量 { get; set; }

    public double? 洗标数量 { get; set; }

    public double? 加工单价 { get; set; }

    public double? 损耗率 { get; set; }

    public bool? HasInit { get; set; }

    public int Id { get; set; }
}
