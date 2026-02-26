using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 客户邮件地址
{
    public string? 客户编号 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 客户名称 { get; set; }

    public string? 邮件联系人 { get; set; }

    public string 电子邮件 { get; set; } = null!;

    public string? 业务员名称 { get; set; }

    public string? 抄送人员 { get; set; }

    public int Id { get; set; }
}
