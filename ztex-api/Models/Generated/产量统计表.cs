using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 产量统计表
{
    public string Uuid { get; set; } = null!;

    public int? 项号 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 订单号 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 客户产品编号 { get; set; }

    public string? 花型中文名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 裁剪尺寸 { get; set; }

    public double? 订单数 { get; set; }

    public double? 数量 { get; set; }

    public string? 数量单位 { get; set; }

    public double? 裁剪数量 { get; set; }

    public double? 缝纫数量 { get; set; }

    public double? 包装数量 { get; set; }

    public double? 打箱数量 { get; set; }

    public string? 更新人 { get; set; }

    public DateTime? 更新时间 { get; set; }

    public int? Kldmxid { get; set; }

    public int? Ctdmxid { get; set; }

    public int Id { get; set; }
}
