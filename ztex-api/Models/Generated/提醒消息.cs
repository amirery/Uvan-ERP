using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 提醒消息
{
    public string 编号 { get; set; } = null!;

    public string? 主题 { get; set; }

    public string? 详细描述 { get; set; }

    public DateTime? 提醒日期 { get; set; }

    public DateTime? 结束日期 { get; set; }

    public string? 循环模式 { get; set; }

    public string? 提醒对象 { get; set; }

    public string? 创建人 { get; set; }

    public DateTime? 创建日期 { get; set; }

    public int Id { get; set; }

    public string? 状态 { get; set; }

    public string? 完成 { get; set; }

    public string? 类型 { get; set; }
}
