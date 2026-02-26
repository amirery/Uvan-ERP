using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 裁剪开料单
{
    public string 开料单号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 订单号 { get; set; }

    public string? 组号 { get; set; }

    public string? 品名简述 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 提交 { get; set; }

    public string? 签审状态 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public int Id { get; set; }

    public bool? 完成 { get; set; }
}
