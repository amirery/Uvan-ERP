using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 客供出货通知单
{
    public string? 批次号 { get; set; }

    public string? 序号 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 条码 { get; set; }

    public string? 货品编码 { get; set; }

    public string? 货品名称 { get; set; }

    public string? 颜色 { get; set; }

    public string? 尺寸 { get; set; }

    public double? 箱规 { get; set; }

    public double? 件数 { get; set; }

    public double? 出货数量 { get; set; }

    /// <summary>
    /// 实时计算
    /// </summary>
    public double? 库存数量 { get; set; }

    public string? 库存库位 { get; set; }

    /// <summary>
    /// 实时计算
    /// </summary>
    public double? 补货数量 { get; set; }

    public string? 补货订单 { get; set; }

    public bool? 已完成 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 所属公司 { get; set; }

    public DateTime? 更新日期 { get; set; }

    public string? 导入文件名 { get; set; }

    public int Id { get; set; }
}
