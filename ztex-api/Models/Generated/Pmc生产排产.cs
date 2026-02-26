using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class Pmc生产排产
{
    public DateTime 生产日期 { get; set; }

    /// <summary>
    /// 月,周,裁剪周,缝纫周,拷扣周,包装周
    /// </summary>
    public string 类型 { get; set; } = null!;

    public double? 工作时间 { get; set; }

    public double? 人数 { get; set; }

    public double? 排产时间 { get; set; }

    public double? 可用时间 { get; set; }

    public double? 负荷率 { get; set; }

    public string? 填报人 { get; set; }

    public DateTime? 填报时间 { get; set; }

    public int Id { get; set; }
}
