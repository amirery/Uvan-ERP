using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 销售单
{
    public string Uuid { get; set; } = null!;

    public string 销售单号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 订单号 { get; set; }

    public DateTime? 发货日期 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 客户名称 { get; set; }

    public string? 客户地址 { get; set; }

    public string? 客户电话 { get; set; }

    public double? 总数量 { get; set; }

    public double? 总金额 { get; set; }

    public string? 业务员 { get; set; }

    public string? 经办人 { get; set; }

    public string? 物流公司 { get; set; }

    public string? 司机电话 { get; set; }

    public string? 出库状态 { get; set; }

    public string? 出库单状态 { get; set; }

    public string? 经理审核 { get; set; }

    public string? 经理审核信息 { get; set; }

    public string? 财务审核 { get; set; }

    public string? 财务审核信息 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 提交 { get; set; }

    public bool? 总经理审核 { get; set; }

    public DateTime? 更新时间 { get; set; }

    public string? 已开发票号码 { get; set; }

    public int Id { get; set; }
}
