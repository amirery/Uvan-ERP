using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class SAttach
{
    public string? 单据名称 { get; set; }

    public string? 单据号码 { get; set; }

    public string? 文件名称 { get; set; }

    public byte[]? 文件内容 { get; set; }

    public string? 上传人 { get; set; }

    public DateTime? 上传日期 { get; set; }

    public int Id { get; set; }
}
