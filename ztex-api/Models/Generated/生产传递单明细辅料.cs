using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 生产传递单明细辅料
{
    public string 生产传递单号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 工艺要求 { get; set; }

    public double? 数量 { get; set; }

    public string? 数量单位 { get; set; }

    public string? 供应商简称 { get; set; }

    public string? 计划到厂时间 { get; set; }

    public string? 备注 { get; set; }

    public byte[]? 辅料图 { get; set; }

    /// <summary>
    /// 可以根据客户产品编号从型库中获取图片
    /// </summary>
    public string? 客户产品编号 { get; set; }

    public string? Uuid { get; set; }

    public string? Id { get; set; }
}
