using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 面料加工单
{
    public string 加工单号 { get; set; } = null!;

    public string? 订单号 { get; set; }

    public DateTime? 日期 { get; set; }

    public DateTime? 交期 { get; set; }

    public string? 品质要求 { get; set; }

    public string? 包装方式 { get; set; }

    public string? 价格条款 { get; set; }

    public string? 注意事项 { get; set; }

    public string? 运输方式 { get; set; }

    public string? 其他 { get; set; }

    public string? 加工单位 { get; set; }

    public string? 送货地址联系人 { get; set; }

    public string? 加工单位电话 { get; set; }

    public string? 加工单位传真 { get; set; }

    public string? 公司抬头 { get; set; }

    public string? 备注 { get; set; }

    public string? 部门编号 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员编号 { get; set; }

    public string? 业务员名称 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 审核ok { get; set; }

    public string? 经理签名 { get; set; }

    public DateTime? 经理日期 { get; set; }

    public string? 经理意见 { get; set; }

    public bool? 经理审核 { get; set; }

    public int Id { get; set; }
}
