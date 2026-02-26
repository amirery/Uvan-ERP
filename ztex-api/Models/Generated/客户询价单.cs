using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 客户询价单
{
    public string 询价单号 { get; set; } = null!;

    public DateTime? 询价日期 { get; set; }

    public string? 单位抬头 { get; set; }

    public string? 客户编号 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 客户名称 { get; set; }

    public string? 国别 { get; set; }

    public string? 价格条款 { get; set; }

    public string? 币别 { get; set; }

    public string? 备注 { get; set; }

    public double? 合计数量 { get; set; }

    public decimal? 合计金额 { get; set; }

    public string? 部门编号 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员编号 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 使用人员 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 作废 { get; set; }

    public int Id { get; set; }

    public int? 总记录数 { get; set; }

    public int? 完成数 { get; set; }

    public bool? 是否完成 { get; set; }
}
