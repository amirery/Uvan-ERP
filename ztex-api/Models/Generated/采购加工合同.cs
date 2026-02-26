using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 采购加工合同
{
    public string 合同号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 合同类型 { get; set; }

    public string? 订单号 { get; set; }

    public DateTime? 交货日期 { get; set; }

    public string? 签订地址 { get; set; }

    public string? 品名简述 { get; set; }

    public string? 供方编号 { get; set; }

    public string? 供方简称 { get; set; }

    public string? 供方名称 { get; set; }

    public string? 供方代表人 { get; set; }

    public string? 供方电话 { get; set; }

    public string? 供方传真 { get; set; }

    public string? 合同条款 { get; set; }

    public string? 需方简称 { get; set; }

    public string? 需方名称 { get; set; }

    public string? 需方代表人 { get; set; }

    public string? 需方传真 { get; set; }

    public string? 备注 { get; set; }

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

    public double? 合计数量 { get; set; }

    public double? 合计金额 { get; set; }

    public int Id { get; set; }

    public string? 审批状态 { get; set; }

    public bool? 审批ok { get; set; }

    public string? 来源计划号 { get; set; }

    public bool? 提交 { get; set; }

    public bool? 审批一级 { get; set; }

    public bool? 审批二级 { get; set; }

    public string? 制单员名称 { get; set; }

    public bool? 总经理审核 { get; set; }

    public double? 损耗率 { get; set; }

    public string? 审批领导 { get; set; }

    public string? 工厂po号 { get; set; }

    public string? 签审状态 { get; set; }

    public string? 采购类型 { get; set; }

    public string? 超料采购原因 { get; set; }

    public bool? 完成 { get; set; }

    public string? 币别 { get; set; }
}
