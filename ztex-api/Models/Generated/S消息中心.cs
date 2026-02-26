using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class S消息中心
{
    public string? 收信人 { get; set; }

    public string? 消息内容 { get; set; }

    public string? 消息类型 { get; set; }

    public string? 发信人 { get; set; }

    public DateTime? 发送时间 { get; set; }

    public bool? 是否已读 { get; set; }

    public DateTime? 读取时间 { get; set; }

    public string? 单据名称 { get; set; }

    public string? 单据号码 { get; set; }

    public string? 消息备注 { get; set; }

    public int Id { get; set; }
}
