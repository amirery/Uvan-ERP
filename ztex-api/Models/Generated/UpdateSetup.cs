using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class UpdateSetup
{
    public string 名称 { get; set; } = null!;

    public DateTime? 时间 { get; set; }

    public string? 版本 { get; set; }

    public string? 版本号 { get; set; }

    public string? 路径 { get; set; }

    public byte[]? 内容 { get; set; }

    public bool? 需强制更新 { get; set; }

    public bool? 更新 { get; set; }

    public int Id { get; set; }
}
