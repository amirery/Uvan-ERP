using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 样品表
{
    public string 样品单号 { get; set; } = null!;

    public string? 类型 { get; set; }

    public string? 货物类型 { get; set; }

    public string? 邮寄单号 { get; set; }

    public string? 邮寄公司 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 客户名称 { get; set; }

    public string? 客户地址 { get; set; }

    public string? 客户电话 { get; set; }

    public string? 客户邮编 { get; set; }

    public string? 客户联系人 { get; set; }

    public string? 国别 { get; set; }

    public string? 城市 { get; set; }

    public string? 体积 { get; set; }

    public string? 总重量 { get; set; }

    public string? 描述 { get; set; }

    public string? 公司抬头 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 联系电话 { get; set; }

    public string? 录入员 { get; set; }

    public bool? 确认标志 { get; set; }

    public string? 确认人 { get; set; }

    public DateTime? 确认日期 { get; set; }

    public string? 使用人员 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 锁定 { get; set; }

    public int Id { get; set; }

    public string? 到付帐号 { get; set; }

    public double? 邮寄费用 { get; set; }

    public double? Usd费用 { get; set; }

    public string? 备注 { get; set; }

    public double? 铲车费 { get; set; }

    public double? 国内运费 { get; set; }

    public double? 卸车费 { get; set; }

    public double? 包装人工费 { get; set; }

    public double? 托盘费用 { get; set; }

    public double? 完全理货费 { get; set; }

    public double? 托盘加固费 { get; set; }

    public double? 检验费 { get; set; }

    public double? 其他费用 { get; set; }

    public double? 代垫费用 { get; set; }

    public string? 省份 { get; set; }

    public string? 件数 { get; set; }
}
