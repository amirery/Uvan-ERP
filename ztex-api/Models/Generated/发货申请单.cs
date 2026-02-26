using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 发货申请单
{
    public string 申请单号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 买方简称 { get; set; }

    public string? 买方名称 { get; set; }

    public string? 商品描述 { get; set; }

    public double? 合计数量 { get; set; }

    public double? 合计金额 { get; set; }

    public string? 申请人 { get; set; }

    public string? 备注 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 使用人员 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 提交 { get; set; }

    public string? 签审状态 { get; set; }

    public string? 卖方简称 { get; set; }

    public int Id { get; set; }

    public bool? 完成 { get; set; }
}
