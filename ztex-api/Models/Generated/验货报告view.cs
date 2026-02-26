using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 验货报告view
{
    public string 验货单号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 订单号 { get; set; }

    public string? 状态 { get; set; }

    public string? 验货种类 { get; set; }

    public string? 产品分类 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 厂家简称 { get; set; }

    public double? 订单数量 { get; set; }

    public double? 已完成数量 { get; set; }

    public double? 抽检数量 { get; set; }

    public double? 不合格数 { get; set; }

    public string? 不合格问题 { get; set; }

    public string? 检验结果 { get; set; }

    public string? 处理意见 { get; set; }

    public string? 验货人员 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 锁定 { get; set; }

    public bool? 提交 { get; set; }

    public bool? 经理审核 { get; set; }

    public bool? 总经理审核 { get; set; }

    public int? MxId { get; set; }
}
