using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 入出库单明细view
{
    public int 方向 { get; set; }

    public string 类型 { get; set; } = null!;

    public string 货品类型 { get; set; } = null!;

    public string? 单据号 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 产品类型 { get; set; }

    public string? 仓库名称 { get; set; }

    public DateTime? 进出仓日期 { get; set; }

    public string? 序号 { get; set; }

    public string? 订单号 { get; set; }

    public string? 工厂简称 { get; set; }

    public string? 工序 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 产品条码 { get; set; }

    public string? 花型中文名称 { get; set; }

    public string? 外型尺寸 { get; set; }

    public string? 门幅 { get; set; }

    public string? 颜色 { get; set; }

    public string? 客户产品编号 { get; set; }

    public double? 匹数 { get; set; }

    public string? 数量单位 { get; set; }

    public double? 数量 { get; set; }

    public double? 码尺 { get; set; }

    public double? 结算数量 { get; set; }

    public double? 次品数量 { get; set; }

    public string? 计价方式 { get; set; }

    public double? 含税单价 { get; set; }

    public double? 含税金额 { get; set; }

    public double? 箱数 { get; set; }

    public double? 装箱数量 { get; set; }

    public string? 库位 { get; set; }

    public string? 存放区 { get; set; }

    public double? 重量 { get; set; }

    public string? 纸箱尺寸 { get; set; }

    public string? 唛头 { get; set; }

    public double? 包装重量 { get; set; }

    public string? 备注 { get; set; }

    public string? 公司抬头 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public int? 库存 { get; set; }

    public bool? 提交 { get; set; }

    public string? 签审状态 { get; set; }

    public int? 可领料 { get; set; }

    public int Id { get; set; }

    public string? 去向订单号 { get; set; }
}
