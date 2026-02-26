using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 发柬埔寨出货单
{
    public string Uuid { get; set; } = null!;

    public string 批次号 { get; set; } = null!;

    public string? 序号 { get; set; }

    public DateOnly? 日期 { get; set; }

    public string? 产品类型 { get; set; }

    public DateOnly? 发货日期 { get; set; }

    public string? 发货方式 { get; set; }

    public DateOnly? 预计到柬日期 { get; set; }

    public string? 订单号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 规格 { get; set; }

    public string? 外形尺寸 { get; set; }

    public string? 门幅 { get; set; }

    public int? 件数 { get; set; }

    public string? 件数单位 { get; set; }

    public string? 拉链颜色 { get; set; }

    public string? 面料颜色 { get; set; }

    public double? 数量 { get; set; }

    public string? 数量单位 { get; set; }

    public string? 备注 { get; set; }

    public string? 新建部门 { get; set; }

    public string? 新建人 { get; set; }

    public DateTime? 新建日期 { get; set; }

    public string? 可编辑人员 { get; set; }

    public string? 更新人 { get; set; }

    public DateTime? 更新日期 { get; set; }

    public string? 签审状态 { get; set; }

    public string? 所属公司 { get; set; }

    public bool? 提交 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 已完成 { get; set; }

    public string? 文件名称 { get; set; }

    /// <summary>
    /// 描述
    /// </summary>
    public string? 描述 { get; set; }

    /// <summary>
    /// 实际出货数量(米/公斤/支/个)
    /// </summary>
    public string? 实际出货数量米公斤支个 { get; set; }

    /// <summary>
    /// 数量(箱/卷)
    /// </summary>
    public string? 数量箱卷 { get; set; }

    /// <summary>
    /// 净重
    /// </summary>
    public string? 净重 { get; set; }

    public int Id { get; set; }
}
