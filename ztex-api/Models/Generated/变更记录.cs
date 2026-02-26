using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 变更记录
{
    public string? 单据名称 { get; set; }

    public string? 单据编号 { get; set; }

    public DateTime? 变更日期 { get; set; }

    public string? 变更摘要 { get; set; }

    public string? 变更内容 { get; set; }

    public string? 变更人 { get; set; }

    public bool? 已删除 { get; set; }

    public int Id { get; set; }
}
