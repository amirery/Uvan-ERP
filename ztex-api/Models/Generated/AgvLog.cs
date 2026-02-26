using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class AgvLog
{
    public string? 接口名称 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 接口地址 { get; set; }

    public string? 输入参数 { get; set; }

    public string? 输出参数 { get; set; }

    public bool? 是否任务 { get; set; }

    public string? 任务id { get; set; }

    public string? 托盘号 { get; set; }

    public string? 起点库位 { get; set; }

    public string? 终点库位 { get; set; }

    public string? 调用人 { get; set; }

    public string? 调用主机 { get; set; }

    public int Id { get; set; }
}
