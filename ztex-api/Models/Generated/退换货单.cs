using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 退换货单
{
    public string? 退货单号 { get; set; }

    public DateTime? 退货日期 { get; set; }

    public string? 公司抬头 { get; set; }

    public string? 厂家编号 { get; set; }

    public string? 厂家简称 { get; set; }

    public string? 厂家名称 { get; set; }

    public string? 经办人 { get; set; }

    public string? 部门编号 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员编号 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }

    public bool? 锁定 { get; set; }

    public string? 客户传真 { get; set; }

    public string? 客户联系人 { get; set; }

    public bool? 已补齐 { get; set; }
}
