using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 信用证
{
    public string 信用证号 { get; set; } = null!;

    public decimal? 信用证金额 { get; set; }

    public string? 担当 { get; set; }

    public string? 担当部门 { get; set; }

    public string? 开证行 { get; set; }

    public string? 申请人客户 { get; set; }

    public DateTime? 开证日 { get; set; }

    public DateTime? 效期 { get; set; }

    public DateTime? 最迟装运期 { get; set; }

    public string? 受益人 { get; set; }

    public string? 通知行 { get; set; }

    public DateTime? 通知日 { get; set; }

    public string? 特殊条款1 { get; set; }

    public string? 特殊条款2 { get; set; }

    public string? 特殊条款3 { get; set; }

    public int? 使用次数 { get; set; }

    public decimal? 使用金额 { get; set; }

    public bool? 执行完毕 { get; set; }

    public DateTime? 录入日期 { get; set; }

    public string? 录入人员 { get; set; }

    public string? 录入部门 { get; set; }

    public int Id { get; set; }
}
