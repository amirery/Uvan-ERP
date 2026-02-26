using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 出库单
{
    public string 出库单号 { get; set; } = null!;

    public string? 产品类型 { get; set; }

    public string? 单据状态 { get; set; }

    public string? 仓库 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 订单号 { get; set; }

    public string? 工厂简称 { get; set; }

    public DateTime? 出货日期 { get; set; }

    public string? 品名简述 { get; set; }

    public string? 公司抬头 { get; set; }

    public string? 部门编号 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员编号 { get; set; }

    public string? 业务员名称 { get; set; }

    public bool? 库存 { get; set; }

    public bool? 锁定 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 审核ok { get; set; }

    public bool? 财务锁定 { get; set; }

    public string? 经理签名 { get; set; }

    public DateTime? 经理日期 { get; set; }

    public string? 经理意见 { get; set; }

    public bool? 经理审核 { get; set; }

    public string? 入库单号 { get; set; }

    public int Id { get; set; }

    public bool? 提交 { get; set; }

    public bool? 审批一级 { get; set; }

    public bool? 审批二级 { get; set; }

    public bool? 总经理审核 { get; set; }

    public string? 仓库名称 { get; set; }

    public string? 生产订单号 { get; set; }

    public string? 生产部门 { get; set; }

    public string? 单据类型 { get; set; }

    public string? 签审状态 { get; set; }

    public bool? 完成 { get; set; }
}
