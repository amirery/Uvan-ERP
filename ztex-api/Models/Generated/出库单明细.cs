using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 出库单明细
{
    public string 出库单号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public bool? 库存 { get; set; }

    public string? 订单号 { get; set; }

    public string? 去向订单号 { get; set; }

    public string? 工厂简称 { get; set; }

    public string? 去向工厂简称 { get; set; }

    public string? 工序 { get; set; }

    public string? 产品类别 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 外型尺寸 { get; set; }

    public string? 门幅 { get; set; }

    public string? 颜色 { get; set; }

    public string? 客户产品编号 { get; set; }

    public string? 花型中文名称 { get; set; }

    public double? 匹数 { get; set; }

    public string? 数量单位 { get; set; }

    /// <summary>
    /// 出库数量(含次品)
    /// </summary>
    public double? 数量 { get; set; }

    public double? 次品数量 { get; set; }

    public double? 件数 { get; set; }

    public double? 箱数 { get; set; }

    public double? 码尺 { get; set; }

    /// <summary>
    /// 结算数量=数量*码尺
    /// </summary>
    public double? 结算数量 { get; set; }

    public string? 计价方式 { get; set; }

    public double? 含税单价 { get; set; }

    public double? 含税金额 { get; set; }

    public string? 出货平台 { get; set; }

    public string? 备注 { get; set; }

    public string? 来源类型 { get; set; }

    public string? 来源单号 { get; set; }

    public string? 来源序号 { get; set; }

    public int? FromId { get; set; }

    public string? 对账标识 { get; set; }

    public int Id { get; set; }

    public string? 网购产品编号 { get; set; }

    public string? 绑定产品编号 { get; set; }

    public string? 产品描述 { get; set; }

    public string? 产品颜色 { get; set; }

    public string? 单件重量 { get; set; }

    public string? 产品属性分类 { get; set; }

    public string? 现布门幅 { get; set; }

    public string? 花型朝向 { get; set; }

    public string? 现布米数 { get; set; }

    public double? 建议售价 { get; set; }

    public string? 单据状态 { get; set; }

    public string? 出库价类型 { get; set; }

    public bool? 是否次品 { get; set; }

    public string? 存放区 { get; set; }

    public double? 重量 { get; set; }

    public string? 纸箱尺寸 { get; set; }

    public string? 唛头 { get; set; }

    public string? 包装重量 { get; set; }

    public string? 产品条码 { get; set; }

    public string? 库位 { get; set; }

    public double? 装箱数量 { get; set; }
}
