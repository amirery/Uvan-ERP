using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 预算单
{
    public string? 预算单号 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 公司名称 { get; set; }

    public string? 预算月份 { get; set; }

    public string? 币别 { get; set; }

    public decimal? 预算金额 { get; set; }

    public string? 备注 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 部门名称 { get; set; }

    public bool? 锁定 { get; set; }

    public int Id { get; set; }

    public string? 所属公司 { get; set; }
}
