using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 应付帐款期初余额表bak
{
    public string 年月 { get; set; } = null!;

    public string 工厂简称 { get; set; } = null!;

    public decimal? 期初余额 { get; set; }

    public decimal? 应付金额 { get; set; }

    public decimal? 已付金额 { get; set; }

    public decimal? 期末余额 { get; set; }

    public decimal? 期初未开票金额 { get; set; }

    public decimal? 本期已开票金额 { get; set; }

    public decimal? 期末未开票金额 { get; set; }

    public decimal? 开票未付 { get; set; }

    public bool? 选择 { get; set; }

    public int Id { get; set; }

    public bool? 停用 { get; set; }

    public string? 所属公司 { get; set; }
}
