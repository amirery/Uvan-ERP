using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 供应商报价表明细
{
    public string 报价表号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public DateTime? 询价日期 { get; set; }

    public DateTime? 报价日期 { get; set; }

    public string? 工厂简称 { get; set; }

    public string? 工艺 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 克重 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 材质 { get; set; }

    public string? 门幅 { get; set; }

    public double? 价格 { get; set; }

    public byte[]? 产品图片 { get; set; }

    public string? 业务员 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }
}
