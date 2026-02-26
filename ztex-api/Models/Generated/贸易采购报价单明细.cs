using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 贸易采购报价单明细
{
    public string 报价单号 { get; set; } = null!;

    public string? 序号 { get; set; }

    public string? 产品类别 { get; set; }

    public string? 供应商编号 { get; set; }

    public string? 供应商简称 { get; set; }

    public DateTime? 报价有效期 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 做工说明 { get; set; }

    public string? 包装说明 { get; set; }

    public string? 价格条件 { get; set; }

    public double? 产品单价 { get; set; }

    public string? 单位 { get; set; }

    public string? 含税 { get; set; }

    public double? 佣金 { get; set; }

    public string? 生产周期 { get; set; }

    public double? 起订量 { get; set; }

    public double? 运费 { get; set; }

    public double? 其他加工费用 { get; set; }

    public double? 最终客户报价 { get; set; }

    public byte[]? 参考图片 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }

    public string? 花型名称 { get; set; }

    public double? 美金单价 { get; set; }

    public string? 起订量单位 { get; set; }
}
