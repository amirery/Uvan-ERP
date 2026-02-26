using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 银行账余额表
{
    public string 公司 { get; set; } = null!;

    public string 年月 { get; set; } = null!;

    public double? 期初余额 { get; set; }

    public double? 本期收入 { get; set; }

    public double? 本期支出 { get; set; }

    public double? 期末余额 { get; set; }

    public bool? 结账 { get; set; }

    public int Id { get; set; }
}
