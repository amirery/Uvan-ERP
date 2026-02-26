using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 柬埔寨面料计划导入日志
{
    public string 导入批次号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 文件名称 { get; set; }

    public string? 文件路径 { get; set; }

    public byte[]? 文件内容 { get; set; }

    public string? 导入人 { get; set; }

    public int Id { get; set; }
}
