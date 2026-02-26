using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 验货明细
{
    public string 验货单号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? Md5 { get; set; }

    public string? 订单号 { get; set; }

    public DateTime? 验货日期 { get; set; }

    public string? 厂家简称 { get; set; }

    public string? 验货种类 { get; set; }

    public string? 生产部门 { get; set; }

    public string? 产品分类 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 产品规格 { get; set; }

    public double? 订单数量 { get; set; }

    public double? 已完成数量 { get; set; }

    public double? 抽检数量 { get; set; }

    public double? 不合格数 { get; set; }

    public string? 不合格问题 { get; set; }

    public string? 检验结果 { get; set; }

    public string? 备注 { get; set; }

    public string? 处理意见 { get; set; }

    public int? Fromid { get; set; }

    public int Id { get; set; }
}
