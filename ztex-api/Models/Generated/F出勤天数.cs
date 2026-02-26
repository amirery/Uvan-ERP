using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class F出勤天数
{
    public string? 年月 { get; set; }

    public string? 岗位级别 { get; set; }

    public int? 应出勤天数 { get; set; }

    /// <summary>
    /// 默认2280
    /// </summary>
    public double? 基本工资 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }
}
