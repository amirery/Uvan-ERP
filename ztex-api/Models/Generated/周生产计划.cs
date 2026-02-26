using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 周生产计划
{
    public string Uuid { get; set; } = null!;

    /// <summary>
    /// 裁剪/缝纫/包装
    /// </summary>
    public string 类型 { get; set; } = null!;

    public int 周 { get; set; }

    public DateTime? 起始日期 { get; set; }

    public DateTime? 结束日期 { get; set; }

    public int? 项号 { get; set; }

    public string? 组别 { get; set; }

    public string? 订单号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 花型中文名称 { get; set; }

    /// <summary>
    /// 订单数量
    /// </summary>
    public double? 数量 { get; set; }

    public DateTime? 交货日期 { get; set; }

    public double? 星期一 { get; set; }

    public double? 星期二 { get; set; }

    public double? 星期三 { get; set; }

    public double? 星期四 { get; set; }

    public double? 星期五 { get; set; }

    public double? 星期六 { get; set; }

    public double? 星期日 { get; set; }

    public double? 周合计 { get; set; }

    public string? 备注 { get; set; }

    public string? 更新人 { get; set; }

    public DateTime? 更新时间 { get; set; }

    public int? Ctdid { get; set; }

    public int Id { get; set; }
}
