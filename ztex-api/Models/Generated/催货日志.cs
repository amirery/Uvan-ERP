using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 催货日志
{
    public string? 催货日志号 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 厂家编号 { get; set; }

    public string? 厂家简称 { get; set; }

    public string? 厂家名称 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 合同编号 { get; set; }

    public DateTime? 工厂交期 { get; set; }

    public DateTime? 工厂确认交期1 { get; set; }

    public DateTime? 工厂确认交期2 { get; set; }

    public DateTime? 工厂确认交期3 { get; set; }

    public DateTime? 工厂发货日期 { get; set; }

    public DateTime? 工厂确认日期 { get; set; }

    public string? 货物状态 { get; set; }

    public DateTime? 到库时间 { get; set; }

    public string? 货物性质 { get; set; }

    public int? 外销id { get; set; }

    public int? 采购id { get; set; }

    public string? 业务员编号 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 部门编号 { get; set; }

    public string? 部门名称 { get; set; }

    public int Id { get; set; }

    public double? 数量 { get; set; }

    public double? 差额 { get; set; }

    public bool? 锁定 { get; set; }

    public string? 其他备注 { get; set; }

    public string? 通知单号 { get; set; }

    public bool? 执行完毕 { get; set; }

    public string? 标志人 { get; set; }

    public DateTime? 标志日期 { get; set; }

    public string? 发运方式更改 { get; set; }

    public string? 更改数量 { get; set; }

    public string? 更改人 { get; set; }
}
