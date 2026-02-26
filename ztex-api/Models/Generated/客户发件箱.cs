using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 客户发件箱
{
    public string 收件人地址 { get; set; } = null!;

    public string? 发件人名称 { get; set; }

    public string? 发件人地址 { get; set; }

    public string? 抄送人地址 { get; set; }

    public DateTime? 发送日期 { get; set; }

    public string? 主题 { get; set; }

    public byte[]? 主体 { get; set; }

    public byte[]? 附件 { get; set; }

    public string? 状态 { get; set; }

    public int Id { get; set; }
}
