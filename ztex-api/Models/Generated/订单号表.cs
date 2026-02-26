using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 订单号表
{
    public string 订单号 { get; set; } = null!;

    /// <summary>
    /// 订单号中仅保留数字的部分
    /// </summary>
    public string? 数字订单号 { get; set; }

    public string? 号码类型 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 订单来源 { get; set; }

    public string? 客户订单号 { get; set; }

    public string? 客户编号 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 客户名称 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 数量 { get; set; }

    public string? 目的港 { get; set; }

    public DateTime? 下单日期 { get; set; }

    public DateTime? 工厂交期 { get; set; }

    public string? 船期 { get; set; }

    public string? 加工单位 { get; set; }

    public string? 操作人 { get; set; }

    public string? 部门编号 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员编号 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 使用人员 { get; set; }

    public bool? 打印 { get; set; }

    public string? 本公司名称 { get; set; }

    public bool? 完成 { get; set; }

    public string? 电商订单 { get; set; }

    public bool? 工厂已完成 { get; set; }

    public string? 理单人员 { get; set; }

    public DateTime? 统计开始日 { get; set; }

    public DateTime? 统计结束日 { get; set; }

    public string? 面料情况 { get; set; }

    public string? 辅料情况 { get; set; }

    public string? 工艺 { get; set; }

    public string? 产品类别 { get; set; }

    public double? 已完成数量 { get; set; }

    public double? 未完成数量 { get; set; }

    public string? 订单备注 { get; set; }

    public bool? 报工状态 { get; set; }

    public string? 订单状态 { get; set; }

    public string? 所属公司 { get; set; }

    public string? 验货状态 { get; set; }

    public bool? 提交 { get; set; }

    public string? 签审状态 { get; set; }

    public string? 评审交期 { get; set; }

    public string? 坯布齐套时间 { get; set; }

    public string? 印染齐套时间 { get; set; }

    public string? 缝纫齐套时间 { get; set; }

    public string? 包装齐套时间 { get; set; }

    public string? 外采完成时间 { get; set; }

    public string? 裁剪上线时间 { get; set; }

    public string? 裁剪完工时间 { get; set; }

    public string? 缝纫上线时间 { get; set; }

    public string? 缝纫完工时间 { get; set; }

    public string? 包装上线时间 { get; set; }

    public string? 包装完工时间 { get; set; }

    public string? 备注 { get; set; }

    public DateTime? 面料交期起 { get; set; }

    public DateTime? 面料交期止 { get; set; }

    public int Id { get; set; }

    public string? 溢短装 { get; set; }

    public string? 工厂完成时间 { get; set; }

    public string? 工厂交期2 { get; set; }

    public string? 工厂 { get; set; }

    public double? 生产st { get; set; }

    public string? 瓶颈工序 { get; set; }

    public DateTime? 更新日期 { get; set; }

    public string? 更新人 { get; set; }

    public string? 产品款式 { get; set; }

    public bool? 需中柬同步 { get; set; }

    public string? 产地 { get; set; }

    public decimal? 销售金额 { get; set; }

    public decimal? 面料成本 { get; set; }

    public decimal? 外购成本 { get; set; }

    public decimal? 辅料成本 { get; set; }

    public decimal? 工厂加工费 { get; set; }

    public bool? 已成本核算 { get; set; }

    public string? 核算人 { get; set; }

    public DateTime? 核算日期 { get; set; }

    public decimal? 外加工费 { get; set; }

    public decimal? 佣金 { get; set; }

    public decimal? 汇率 { get; set; }
}
