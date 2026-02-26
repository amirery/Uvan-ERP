using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 实际发运清单
{
    public string? 发票号 { get; set; }

    public DateTime? 发票日期 { get; set; }

    public string? 公司抬头 { get; set; }

    public bool? 打印 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 部门名称 { get; set; }

    public int Id { get; set; }

    public bool? 锁定 { get; set; }
}
