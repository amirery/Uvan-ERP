using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 生产传递单
{
    public string 生产传递单号 { get; set; } = null!;

    public string? 格式类型 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 订单号 { get; set; }

    public string? 客户订单号 { get; set; }

    public string? 下单人 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 总数量 { get; set; }

    public DateTime? 下单日期 { get; set; }

    public DateTime? 交货日期 { get; set; }

    public DateTime? 胚布日期 { get; set; }

    public DateTime? 色胚日期 { get; set; }

    public DateTime? 辅料日期 { get; set; }

    public string? 面料要求 { get; set; }

    public string? 面布 { get; set; }

    public string? 内帘 { get; set; }

    public string? 拼接材料 { get; set; }

    public string? 辅料明细 { get; set; }

    public string? 包装要求 { get; set; }

    public string? 数量要求 { get; set; }

    public string? 做工要求 { get; set; }

    public byte[]? 做工要求示例图 { get; set; }

    public byte[]? 洗标图 { get; set; }

    public string? 装箱要求及箱唛 { get; set; }

    public string? 备注 { get; set; }

    public string? 部门编号 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员编号 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 使用人员 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 提交 { get; set; }

    public bool? 审批ok { get; set; }

    public bool? 经理审核 { get; set; }

    public string? 经理签名 { get; set; }

    public DateTime? 经理日期 { get; set; }

    public string? 经理意见 { get; set; }

    public int Id { get; set; }

    public string? 箱唛 { get; set; }

    public bool? 完成 { get; set; }

    public string? 计划号 { get; set; }

    public bool? 审批一级 { get; set; }

    public bool? 审批二级 { get; set; }

    public string? 面料明细 { get; set; }

    public string? 成品要求 { get; set; }

    public string? 坯布数量 { get; set; }

    public bool? 总经理审核 { get; set; }

    public byte[]? 包装要求图 { get; set; }

    public byte[]? 箱唛图 { get; set; }

    public string? 坯布要求 { get; set; }

    public string? 理单人员 { get; set; }

    public string? 审批领导 { get; set; }

    public string? 工价方案 { get; set; }

    public DateTime? 更新日期 { get; set; }

    public string? 验货状态 { get; set; }

    public string? 签审状态 { get; set; }

    public string? 技术人员 { get; set; }

    public string? 溢短装 { get; set; }

    public bool? 面料已审核 { get; set; }

    public string? 面料已审核日期 { get; set; }

    public bool? 缝制已审核 { get; set; }

    public string? 缝制已审核日期 { get; set; }

    public bool? 工艺已审核 { get; set; }

    public string? 工艺已审核日期 { get; set; }

    public string? 技术签审状态 { get; set; }

    public byte[]? 辅料明细图 { get; set; }

    public DateTime? 提交时间 { get; set; }

    public DateTime? 验货日期 { get; set; }

    public bool? 裁剪已完成 { get; set; }

    public string? 生产工厂 { get; set; }

    public DateTime? 工厂交货日期 { get; set; }

    public string? 工厂订单号 { get; set; }

    public string? 订仓计划 { get; set; }

    public string? 追踪码 { get; set; }

    public string? 产地 { get; set; }
}
