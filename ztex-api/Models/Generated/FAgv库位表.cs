using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class FAgv库位表
{
    public string 库位码 { get; set; } = null!;

    public string? 库位名 { get; set; }

    public string? 库区 { get; set; }

    public string? 库区名称 { get; set; }

    public string? 排 { get; set; }

    public string? 列 { get; set; }

    public string? 层 { get; set; }

    public string? 进叉方向 { get; set; }

    public int? 限高 { get; set; }

    public string? 托盘号 { get; set; }

    public string? 禁用 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }
}
