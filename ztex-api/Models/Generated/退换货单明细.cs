using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 退换货单明细
{
    public string? 退货单号 { get; set; }

    public string? 序号 { get; set; }

    public string? 合同编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public double? 合同数量 { get; set; }

    public double? 到货数量 { get; set; }

    public double? 退货数量 { get; set; }

    public string? 验货单号 { get; set; }

    public string? 退换货原因 { get; set; }

    public string? 备注 { get; set; }

    public int 采购id { get; set; }

    public int Id { get; set; }

    public bool? 已补齐 { get; set; }
}
