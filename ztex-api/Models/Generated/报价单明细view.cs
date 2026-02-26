using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 报价单明细view
{
    public string 报价单号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 国别 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 客户名称 { get; set; }

    public string? 外币币别 { get; set; }

    public double? 汇率 { get; set; }

    public string? 录入员 { get; set; }

    public string? 客户商品编号 { get; set; }

    public string? 类别 { get; set; }

    public string? 产品类别 { get; set; }

    public string? 花型名称 { get; set; }

    public string? 花型英文名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 面料要求 { get; set; }

    public string? 做工要求 { get; set; }

    public string? 包装要求 { get; set; }

    public string? 价格条件 { get; set; }

    public double? 产品单价 { get; set; }

    public double? 含佣 { get; set; }

    public string? 报价人 { get; set; }

    public string? 报价部门 { get; set; }

    public double? 起订量 { get; set; }

    public string? 颜色 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 部门名称 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 提交 { get; set; }

    public string? 签审状态 { get; set; }

    public int BjdId { get; set; }

    public int? Id { get; set; }
}
