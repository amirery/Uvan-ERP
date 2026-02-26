using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 产品表网购表
{
    public string 网购产品编号 { get; set; } = null!;

    public string? 绑定产品编号 { get; set; }

    public string? 产品类别 { get; set; }

    public string? 产品描述 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 产品颜色 { get; set; }

    public string? 单件重量 { get; set; }

    public string? 产品图片 { get; set; }

    public string? 产品细节图片1 { get; set; }

    public string? 产品细节图片2 { get; set; }

    public string? 产品细节图片3 { get; set; }

    public string? 产品细节图片4 { get; set; }

    public double? 库存数量 { get; set; }

    public string? 花型中文名称 { get; set; }

    public string? 产品属性分类 { get; set; }

    public string? 现布门幅 { get; set; }

    public string? 花型朝向 { get; set; }

    public string? 现布米数 { get; set; }

    public double? 建议售价 { get; set; }

    public int Id { get; set; }

    public double? 天猫价 { get; set; }

    public double? 京东价 { get; set; }

    public double? A1688价 { get; set; }

    public double? 分销价 { get; set; }

    public double? 淘宝价 { get; set; }

    public double? 成本价 { get; set; }
}
