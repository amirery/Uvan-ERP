using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 生产报工产品
{
    public string Uuid { get; set; } = null!;

    public string 报工单号 { get; set; } = null!;

    public string? 序号 { get; set; }

    public string? 订单号 { get; set; }

    public string? 生产传递单号 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 客户产品编号 { get; set; }

    public string? 计量单位 { get; set; }

    public double? 订单数 { get; set; }

    public string? 工序 { get; set; }

    public string? 工序备注 { get; set; }

    public double? 工价 { get; set; }

    public double? 浮动工价 { get; set; }

    public double? 合计产量 { get; set; }

    public int Id { get; set; }

    public string? Md5 { get; set; }

    public double? 累计产量 { get; set; }

    public string? 花型中文名称 { get; set; }

    public string? Md52 { get; set; }

    public string? 柜型 { get; set; }

    public double? 货柜数量 { get; set; }

    public double? 立方数 { get; set; }
}
