using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 信用证使用
{
    public string? 信用证号 { get; set; }

    public string? 担当 { get; set; }

    public string? 箱单号 { get; set; }

    public string 外销发票号 { get; set; } = null!;

    public DateTime? 装船日 { get; set; }

    public decimal? 金额 { get; set; }

    public string? 备注 { get; set; }

    public bool 是否收汇 { get; set; }

    public string? 担当部门 { get; set; }

    public string? 录入部门 { get; set; }

    public string? 录入人员 { get; set; }

    public DateTime? 录入日期 { get; set; }

    public int Id { get; set; }
}
