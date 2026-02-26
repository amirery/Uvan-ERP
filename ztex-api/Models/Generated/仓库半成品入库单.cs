using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 仓库半成品入库单
{
    public string 入库单号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    /// <summary>
    /// 默认为“半成品”
    /// </summary>
    public string? 产品类型 { get; set; }

    public DateTime? 送货日期 { get; set; }

    public string? 公司抬头 { get; set; }

    public string? 订单号 { get; set; }

    public string? 仓库名称 { get; set; }

    public string? 品名简述 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 制单员名称 { get; set; }

    public double? 合计数量 { get; set; }

    public double? 合计金额 { get; set; }

    public string? 备注 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 提交 { get; set; }

    public string? 签审状态 { get; set; }

    public int Id { get; set; }

    public bool? 完成 { get; set; }
}
