using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 生产阿米巴算料表
{
    /// <summary>
    /// 默认=生产传递单明细之生产传递单号-序号
    /// </summary>
    public string Uuid { get; set; } = null!;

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
