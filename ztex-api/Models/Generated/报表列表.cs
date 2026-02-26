using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 报表列表
{
    public string? 报表主键 { get; set; }

    public string? 报表标题 { get; set; }

    public byte[]? 报表内容 { get; set; }

    public string? 报表sql { get; set; }

    public bool? 使用本地文件 { get; set; }

    public DateTime? 文件日期 { get; set; }

    public int Id { get; set; }
}
