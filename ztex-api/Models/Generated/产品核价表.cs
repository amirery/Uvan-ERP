using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 产品核价表
{
    public string 产品编号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 订单号 { get; set; }

    public string? 面料 { get; set; }

    public string? 印花方式 { get; set; }

    public string? 门幅 { get; set; }

    public double? 坯布价格 { get; set; }

    public double? 尺寸宽 { get; set; }

    public double? 尺寸高 { get; set; }

    public string? 经纬向 { get; set; }

    public double? 缩率 { get; set; }

    public double? 每米的面料成本 { get; set; }

    public double? 不含运税价 { get; set; }

    public double? 布的成本 { get; set; }

    public double? 用料 { get; set; }

    public double? 利润率 { get; set; }

    /// <summary>
    /// =用料*每米的面料成本
    /// </summary>
    public double? 面料成本 { get; set; }

    public double? 工序成本 { get; set; }

    public double? 报价 { get; set; }

    public string? 部门编号 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员编号 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 使用人员 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 提交 { get; set; }

    public bool? 审批一级 { get; set; }

    public bool? 审批二级 { get; set; }

    public string? 审批领导 { get; set; }

    public int Id { get; set; }

    public double? 漂白价 { get; set; }

    public double? 防水价 { get; set; }

    public double? 涂层价 { get; set; }

    public double? 印花价 { get; set; }

    public double? 拷扣价 { get; set; }

    public double? 铅线每米价 { get; set; }

    public double? 挂钩价 { get; set; }

    public double? 做工价 { get; set; }

    public double? 袋子价 { get; set; }

    public double? 衬板价 { get; set; }

    public double? 彩卡价 { get; set; }

    public double? 洗标价 { get; set; }

    public double? 运费价 { get; set; }

    public double? 纸箱 { get; set; }

    public double? 汇率 { get; set; }

    public string? 签审状态 { get; set; }

    public bool? 完成 { get; set; }
}
