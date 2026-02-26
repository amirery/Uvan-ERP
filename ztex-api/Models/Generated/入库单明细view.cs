using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 入库单明细view
{
    public string? 订单号 { get; set; }

    public string 工序 { get; set; } = null!;

    public string 工厂简称 { get; set; } = null!;

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 门幅 { get; set; }

    public string? 颜色 { get; set; }

    public string? 外型尺寸 { get; set; }

    public string? 产品类型 { get; set; }

    public bool? 库存 { get; set; }

    public DateTime? 日期 { get; set; }

    public DateTime? 送货日期 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 仓库名称 { get; set; }

    public string? 品名简述 { get; set; }

    public bool? 财务锁定 { get; set; }

    public string 入库单号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? 产品类别 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 客户产品编号 { get; set; }

    public string? 花型中文名称 { get; set; }

    public double? 匹数 { get; set; }

    public string? 数量单位 { get; set; }

    public double? 数量 { get; set; }

    public double? 件数 { get; set; }

    public double? 箱数 { get; set; }

    public double? 码尺 { get; set; }

    public double? 结算数量 { get; set; }

    public string? 计价方式 { get; set; }

    public double? 含税单价 { get; set; }

    public double? 含税金额 { get; set; }

    public string? 备注 { get; set; }

    public string? 来源合同号 { get; set; }

    public string? 来源序号 { get; set; }

    public int? FromId { get; set; }

    public string? 对账标识 { get; set; }

    public int Id { get; set; }

    public int? OrgId { get; set; }

    public double? 退库数量 { get; set; }

    public double? 出库数 { get; set; }

    public decimal? 库存结余 { get; set; }

    public decimal? 结余匹数 { get; set; }

    public string? 单据类型 { get; set; }

    public string? 存放区 { get; set; }

    public double? 重量 { get; set; }

    public bool? 完成 { get; set; }
}
