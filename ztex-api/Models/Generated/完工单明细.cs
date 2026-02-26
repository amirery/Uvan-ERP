using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 完工单明细
{
    public string 完工单号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? 工序 { get; set; }

    public string? 订单号 { get; set; }

    public string? 客户产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 统计品名 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 花型中文名称 { get; set; }

    public string? 完工部门 { get; set; }

    public string? 完工人员 { get; set; }

    public double? 完工数量 { get; set; }

    public string? 数量单位 { get; set; }

    public double? 工价 { get; set; }

    public double? 金额 { get; set; }

    public string? 来源工价单号 { get; set; }

    public string? 来源序号 { get; set; }

    public string? 手工序号 { get; set; }

    public int Id { get; set; }

    public string? 工价来源 { get; set; }
}
