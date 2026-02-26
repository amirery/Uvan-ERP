using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 生产生产明细管理view
{
    public string? Uuid { get; set; }

    public DateTime? 日期 { get; set; }

    public string 生产传递单号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? 订单号 { get; set; }

    public string 产品编号 { get; set; } = null!;

    public string? 产品名称 { get; set; }

    public string? 中文名称 { get; set; }

    public string? 花型中文名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 颜色 { get; set; }

    public string? 面布颜色 { get; set; }

    public string? 拼接颜色 { get; set; }

    public string? 大扣颜色 { get; set; }

    public string? 流转码 { get; set; }

    public double? 扫码入库数量 { get; set; }

    public string? 产品款式 { get; set; }

    public string? 花型确认 { get; set; }

    public string? 追踪码 { get; set; }

    public double? 数量 { get; set; }

    public string? 数量单位 { get; set; }

    public int? 绣片单耗 { get; set; }

    public double? 绣片计划数 { get; set; }

    public DateTime? 绣花片计划上线日期 { get; set; }

    public DateOnly? 绣花片计划完成日期 { get; set; }

    public int? 绣片排单数 { get; set; }

    public double? 绣片完成数 { get; set; }

    public int? 绣片次品数 { get; set; }

    public int? 绣片生产入库片数 { get; set; }

    public int? 绣片生产出库片数 { get; set; }

    public double 绣片缺数 { get; set; }

    public double? 绣片入库数 { get; set; }

    public double? 绣片出库数 { get; set; }

    public double 绣片库存 { get; set; }

    public int? 裁剪排单数 { get; set; }

    public int? 裁剪完成数 { get; set; }

    public int? 裁剪次品数 { get; set; }

    public int? 裁剪未完成数 { get; set; }

    public int? 缝纫排单数 { get; set; }

    public double? 缝纫完成数 { get; set; }

    public int? 缝纫次品数 { get; set; }

    public double 缝纫未完成数 { get; set; }

    public int? 防尘袋排单数 { get; set; }

    public int? 防尘袋完成数 { get; set; }

    public int? 防尘袋未完成数 { get; set; }

    public double? 首检完成数 { get; set; }

    public int? 首检次品数 { get; set; }

    public double? 检验完成数 { get; set; }

    public int? 检验次品数 { get; set; }

    public double? 包装排单数 { get; set; }

    public int? 包装完成数 { get; set; }

    public int? 包装次品数 { get; set; }

    public double 包装未完成数 { get; set; }

    public int? 包装出货数 { get; set; }

    public int? 包装未出货数 { get; set; }

    public string? 客户产品编号 { get; set; }

    public int Id { get; set; }

    public string? Lduuid { get; set; }
}
