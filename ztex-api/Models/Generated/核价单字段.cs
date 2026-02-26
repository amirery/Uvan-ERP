using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 核价单字段
{
    public string 字段名称 { get; set; } = null!;

    /// <summary>
    /// 文本/数字/日期
    /// </summary>
    public string? 字段类型 { get; set; }

    /// <summary>
    /// 文本框/数字框/百分比/下拉框/按钮框/日期框
    /// </summary>
    public string? 输入框类型 { get; set; }

    /// <summary>
    /// 1/2
    /// </summary>
    public int? 表格号 { get; set; }

    public int? 位置序号 { get; set; }

    /// <summary>
    /// 白色/黄色/天蓝色/灰色/红色
    /// </summary>
    public string? 提示颜色 { get; set; }

    public bool? 内置字段 { get; set; }

    public bool? 禁用 { get; set; }

    public int Id { get; set; }

    public string? 字段描述 { get; set; }

    public string? 显示格式 { get; set; }

    public bool? 已删除 { get; set; }

    public string? 下拉项列表 { get; set; }
}
