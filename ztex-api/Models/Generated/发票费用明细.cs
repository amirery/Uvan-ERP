using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 发票费用明细
{
    public string 发票号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? 订单号 { get; set; }

    public string? 货代名称 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 费用名称 { get; set; }

    public string? 花型颜色 { get; set; }

    public byte[]? 花型图片 { get; set; }

    public double? 套色 { get; set; }

    public double? 套色单价 { get; set; }

    public double? 金额 { get; set; }

    public string? 备注 { get; set; }

    public double? 无税金额 { get; set; }

    public double? 税率 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 业务员 { get; set; }

    public int Id { get; set; }

    public bool? 完成 { get; set; }
}
