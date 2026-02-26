using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 生产绣片每日数view
{
    public string? Lduuid { get; set; }

    public DateOnly? 入库日期 { get; set; }

    public int? 当天检验完成数 { get; set; }
}
