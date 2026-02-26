using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 生产入库扫码
{
    public string? 流转码 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 订单号 { get; set; }

    /// <summary>
    /// 花型名称
    /// </summary>
    public string? 花型中文名称 { get; set; }

    public string? 颜色 { get; set; }

    /// <summary>
    /// 尺寸
    /// </summary>
    public string? 产品规格 { get; set; }

    public double? 装箱数量 { get; set; }

    public double? 箱数 { get; set; }

    public double? 合计数量 { get; set; }

    public string? 扫码人 { get; set; }

    /// <summary>
    /// 流转码,员工码,无效码
    /// </summary>
    public string? 码类型 { get; set; }

    public string? 主机 { get; set; }

    public string? 批次号 { get; set; }

    public int Id { get; set; }

    public string? 批次条码 { get; set; }

    public string? 混装号 { get; set; }

    public string? 装箱描述 { get; set; }

    public string? 修改记录 { get; set; }

    public string? 原始条码 { get; set; }

    public string? 托盘号 { get; set; }

    public string? 成品入库单号 { get; set; }

    public string? 产品编号 { get; set; }
}
