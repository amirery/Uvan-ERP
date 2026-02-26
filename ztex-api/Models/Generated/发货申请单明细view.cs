using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 发货申请单明细view
{
    public string? 申请单号 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 买方简称 { get; set; }

    public string? 买方名称 { get; set; }

    public string 序号 { get; set; } = null!;

    public string? 订单号 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 颜色 { get; set; }

    public string? 数量单位 { get; set; }

    public double? 出货数量 { get; set; }

    public double? 单价 { get; set; }

    public double? 金额 { get; set; }

    public string? 备注 { get; set; }

    public string? 申请人 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 使用人员 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 提交 { get; set; }

    public string? 签审状态 { get; set; }

    public string? 卖方简称 { get; set; }

    public string Htmxuuid { get; set; } = null!;

    public int Id { get; set; }
}
