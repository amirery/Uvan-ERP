using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 仓库成品移库明细
{
    public string? Ykuuid { get; set; }

    public string? 流转码 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? Out库位 { get; set; }

    public double? Out箱数 { get; set; }

    public double? Out数量 { get; set; }

    public string? In库位 { get; set; }

    public double? In箱数 { get; set; }

    public double? In数量 { get; set; }

    public string? 备注 { get; set; }

    public string? 移库人 { get; set; }

    public int Id { get; set; }
}
