using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 仓库期初余额表
{
    public string 年月 { get; set; } = null!;

    public string 产品类型 { get; set; } = null!;

    public string 产品编号 { get; set; } = null!;

    public string? 中文名称 { get; set; }

    public string? 产品规格 { get; set; }

    /// <summary>
    /// 计量单位(匹/箱)
    /// </summary>
    public double? 期初件数 { get; set; }

    public double? 期初数量 { get; set; }

    public bool? 本月已结账 { get; set; }

    public int Id { get; set; }
}
