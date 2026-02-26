using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 样品开发单明细
{
    public string 开发单号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? 业务员 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public byte[]? 产品图片 { get; set; }

    public string? 材质 { get; set; }

    public string? 门幅 { get; set; }

    public string? 工艺 { get; set; }

    public string? 要求完成时间 { get; set; }

    public string? 样品类型 { get; set; }

    public string? 订单号 { get; set; }

    public string? 定单号 { get; set; }

    public double? 坯布价格 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 起订量 { get; set; }

    public string? 工厂简称 { get; set; }

    public DateTime? 目标开发完成时间 { get; set; }

    public string? 样品需要米数 { get; set; }

    public string? 打样制版费 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }
}
