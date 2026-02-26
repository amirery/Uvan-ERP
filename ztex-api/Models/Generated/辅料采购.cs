using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 辅料采购
{
    public string 采购编号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 订单号 { get; set; }

    public string? 送货地点 { get; set; }

    public DateTime? 交货日期 { get; set; }

    public string? 工厂编号 { get; set; }

    public string? 工厂简称 { get; set; }

    public string? 生产单位 { get; set; }

    public string? 联系人 { get; set; }

    public string? 联系电话 { get; set; }

    public string? 备注 { get; set; }

    public string? 下单人 { get; set; }

    public string? 审核人 { get; set; }

    public string? 部门编号 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员编号 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 使用人员 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 审核ok { get; set; }

    public string? 经理签名 { get; set; }

    public DateTime? 经理日期 { get; set; }

    public string? 经理意见 { get; set; }

    public bool? 经理审核 { get; set; }

    public int Id { get; set; }

    public string? 本公司抬头 { get; set; }
}
