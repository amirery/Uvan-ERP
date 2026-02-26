using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 现金账明细
{
    public string 对账单号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? 公司 { get; set; }

    public string? 年月 { get; set; }

    public string? 日期 { get; set; }

    public string? 凭证编号 { get; set; }

    public string? 事项摘要 { get; set; }

    public double? 收入 { get; set; }

    public double? 支出 { get; set; }

    public double? 余额 { get; set; }

    public int Id { get; set; }
}
