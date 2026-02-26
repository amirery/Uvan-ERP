using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 窗帘大货贴纸
{
    public string Uuid { get; set; } = null!;

    public string? 批次号 { get; set; }

    public string? 序号 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 货品编码 { get; set; }

    public string? 材质 { get; set; }

    public string? 颜色 { get; set; }

    public string? 尺寸 { get; set; }

    public string? 订单数量 { get; set; }

    public string? 装箱数条 { get; set; }

    public string? 工艺 { get; set; }

    public string? 条码 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public bool? 提交 { get; set; }

    public string? 签审状态 { get; set; }

    public string? 所属公司 { get; set; }

    public bool? 打印 { get; set; }

    public DateTime? 更新日期 { get; set; }

    public bool? 已完成 { get; set; }

    /// <summary>
    /// 箱数
    /// </summary>
    public string? 箱数 { get; set; }

    /// <summary>
    /// 备注
    /// </summary>
    public string? 备注 { get; set; }

    /// <summary>
    /// 商品名
    /// </summary>
    public string? 商品名 { get; set; }

    /// <summary>
    /// 产品数量
    /// </summary>
    public string? 产品数量 { get; set; }

    /// <summary>
    /// 袋数
    /// </summary>
    public string? 袋数 { get; set; }

    /// <summary>
    /// 装箱数
    /// </summary>
    public string? 装箱数 { get; set; }

    /// <summary>
    /// 装箱单位
    /// </summary>
    public string? 装箱单位 { get; set; }

    public int Id { get; set; }
}
