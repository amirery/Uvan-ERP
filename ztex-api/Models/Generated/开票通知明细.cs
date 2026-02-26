using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 开票通知明细
{
    public string? 开票通知号 { get; set; }

    public string? 序号 { get; set; }

    public string? 发票号 { get; set; }

    public string? 报关发票号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 中文名称 { get; set; }

    public string? 产品规格 { get; set; }

    public double? 数量 { get; set; }

    public string? 数量单位 { get; set; }

    public double? 收购单价 { get; set; }

    public double? 收购金额 { get; set; }

    public double? 开票单价 { get; set; }

    public double? 开票金额 { get; set; }

    public double? 换汇成本 { get; set; }

    public double? 退税率 { get; set; }

    public double? 退税金额 { get; set; }

    public double? 报关金额 { get; set; }

    public string? 核销单号 { get; set; }

    public string? 工厂编号 { get; set; }

    public string? 工厂简称 { get; set; }

    public string? 工厂名称 { get; set; }

    public int? 外销id { get; set; }

    public int? 采购id { get; set; }

    public int Id { get; set; }

    public string? 合同编号 { get; set; }

    public string? 处理意见 { get; set; }

    public bool? 处理完成 { get; set; }
}
