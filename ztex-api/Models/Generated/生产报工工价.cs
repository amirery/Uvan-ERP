using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 生产报工工价
{
    public string? 订单号 { get; set; }

    public string? 生产传递单号 { get; set; }

    public string? 客户产品编号 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 生产部门 { get; set; }

    public string? 工序 { get; set; }

    public double? 工价 { get; set; }

    public int Id { get; set; }

    public double? 浮动工价 { get; set; }
}
