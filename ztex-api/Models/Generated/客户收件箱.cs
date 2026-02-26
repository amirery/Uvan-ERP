using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 客户收件箱
{
    public string? 发件人地址 { get; set; }

    public string? 收件人地址 { get; set; }

    public DateTime? 对方日期 { get; set; }

    public string? 主题 { get; set; }

    public byte[]? 主体 { get; set; }

    public byte[]? 附件 { get; set; }

    public DateTime? 接收日期 { get; set; }

    public string? 状态 { get; set; }

    public int Id { get; set; }
}
