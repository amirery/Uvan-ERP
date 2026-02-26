using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 预录单登记表
{
    public string 预录单号 { get; set; } = null!;

    public string? 报关单号 { get; set; }

    public DateTime? 收到日期 { get; set; }

    public string? 经办人 { get; set; }

    public string? 备注 { get; set; }

    public string? 部门编号 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员编号 { get; set; }

    public string? 业务员名称 { get; set; }

    public int Id { get; set; }
}
