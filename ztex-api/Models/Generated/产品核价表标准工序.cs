using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 产品核价表标准工序
{
    public string? 工序序号 { get; set; }

    public string 工序名称 { get; set; } = null!;

    public string? 定价依赖内容 { get; set; }

    public string? 价格显示标题 { get; set; }

    /// <summary>
    /// 数值；百分比
    /// </summary>
    public string? 值类型 { get; set; }

    /// <summary>
    /// 0.00；0%
    /// </summary>
    public string? 值显示格式 { get; set; }

    public bool? 是否统计 { get; set; }

    public string? 工序类型 { get; set; }

    public double? 工序默认值 { get; set; }

    public string? 工序备注 { get; set; }

    public bool? 主表创建字段 { get; set; }

    public bool? 禁用 { get; set; }

    public int Id { get; set; }
}
