using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 银行账主表
{
    public string 对账单号 { get; set; } = null!;

    public DateTime? 制单日期 { get; set; }

    public string? 年月 { get; set; }

    public string? 公司 { get; set; }

    public double? 收入总金额 { get; set; }

    public double? 支出总金额 { get; set; }

    public bool? 锁定 { get; set; }

    public bool? 财务锁定 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 审核ok { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public int Id { get; set; }
}
