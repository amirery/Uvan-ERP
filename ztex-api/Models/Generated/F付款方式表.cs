using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class F付款方式表
{
    public string 编码 { get; set; } = null!;

    /// <summary>
    /// 现金/银行
    /// </summary>
    public string? 类型 { get; set; }

    public string? 付款方式 { get; set; }

    public string? 中文名 { get; set; }

    public int Id { get; set; }
}
