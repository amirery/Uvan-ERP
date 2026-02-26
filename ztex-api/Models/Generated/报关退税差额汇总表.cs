using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 报关退税差额汇总表
{
    public string? 发票号 { get; set; }

    public string? 合同号 { get; set; }

    public string? 订单号 { get; set; }

    public string? 产品规格 { get; set; }

    public double? 数量 { get; set; }

    public double? 收购单价 { get; set; }

    public double? 退税率 { get; set; }

    public double? 退税差额 { get; set; }

    public string? 备注 { get; set; }

    public string? 处理意见 { get; set; }

    public int? Mx1id { get; set; }

    public int? Mx2id { get; set; }

    public int Id { get; set; }

    public double? 议付数量 { get; set; }

    public double? 报关数量 { get; set; }

    public DateTime? 发票日期 { get; set; }
}
