using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 外发加工单明细
{
    public string 加工单号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public double? 数量 { get; set; }

    public double? 加工单价 { get; set; }

    public string? 计量单位 { get; set; }

    public string? 做工要求 { get; set; }

    public string? 洗标 { get; set; }

    public string? 衬 { get; set; }

    public string? 铅线 { get; set; }

    public string? 橡皮条 { get; set; }

    public string? 加工内容 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }
}
