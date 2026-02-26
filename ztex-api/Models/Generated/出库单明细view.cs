using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 出库单明细view
{
    public string? 出库单号 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 订单号 { get; set; }

    public string? 工厂简称 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 门幅 { get; set; }

    public string? 颜色 { get; set; }

    public double? 匹数 { get; set; }

    public double? 数量 { get; set; }

    public string? 数量单位 { get; set; }

    public double? 含税单价 { get; set; }

    public double? 含税金额 { get; set; }

    public bool? 库存 { get; set; }

    public string? 产品类型 { get; set; }

    public string? 品名简述 { get; set; }

    public string? 仓库名称 { get; set; }

    public string? 去向工厂简称 { get; set; }

    public string? 去向订单号 { get; set; }

    public bool? 财务锁定 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 单据状态 { get; set; }

    public int Id { get; set; }

    public string? 单据类型 { get; set; }

    public string? 生产部门 { get; set; }

    public string? 生产订单号 { get; set; }

    public string? 存放区 { get; set; }

    public string? 备注 { get; set; }

    public double? 重量 { get; set; }

    public bool? 完成 { get; set; }
}
