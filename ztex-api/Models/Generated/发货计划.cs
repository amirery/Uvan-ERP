using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 发货计划
{
    public string 计划号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    /// <summary>
    /// 外销/内销
    /// </summary>
    public string? 销售类型 { get; set; }

    public string? 发票号 { get; set; }

    public DateTime? 发货日期 { get; set; }

    public string? 订单号 { get; set; }

    public string? 所属公司 { get; set; }

    public string? 买方简称 { get; set; }

    public string? 买方名称 { get; set; }

    public string? 商品描述 { get; set; }

    public double? 合计数量 { get; set; }

    public string? 币别 { get; set; }

    public double? 合计金额 { get; set; }

    public string? 业务员 { get; set; }

    public string? 制单部门 { get; set; }

    public string? 制单员名称 { get; set; }

    public string? 使用人员 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 提交 { get; set; }

    public string? 签审状态 { get; set; }

    public bool? 完成 { get; set; }

    public string? 装箱箱型 { get; set; }

    public string? 溢短装 { get; set; }

    public string? 是否分批装运 { get; set; }

    public string? 订仓状态 { get; set; }

    public DateTime? 预计发货日期 { get; set; }

    public DateTime? 订仓日期 { get; set; }

    public string? 验货状态 { get; set; }

    public DateTime? 验货日期 { get; set; }

    public string? 验货人 { get; set; }

    public string? 备注 { get; set; }

    public string? 备注2 { get; set; }

    public int Id { get; set; }

    public string? 变更备注 { get; set; }
}
