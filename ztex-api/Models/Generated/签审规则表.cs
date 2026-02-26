using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 签审规则表
{
    public string 单据名称 { get; set; } = null!;

    public string? 实体表名 { get; set; }

    public bool? 开启提交 { get; set; }

    public bool? 开启签审 { get; set; }

    public int? 总签审层级 { get; set; }

    public string? 一级签审 { get; set; }

    public string? 二级签审 { get; set; }

    public string? 三级签审 { get; set; }

    public string? 四级签审 { get; set; }

    public string? 五级签审 { get; set; }

    public int? 签审通过层级 { get; set; }

    /// <summary>
    /// 商品明细数据源
    /// </summary>
    public string? 明细数据源 { get; set; }

    public string? 窗体类名 { get; set; }

    public string? 金额字段 { get; set; }

    public decimal? 一级起评金额 { get; set; }

    public decimal? 二级起评金额 { get; set; }

    public decimal? 三级起评金额 { get; set; }

    public decimal? 四级起评金额 { get; set; }

    public decimal? 五级起评金额 { get; set; }

    public int Id { get; set; }

    public bool? 签审后仍允许编辑 { get; set; }

    public string? 六级签审 { get; set; }

    public decimal? 六级起评金额 { get; set; }

    public string? 七级签审 { get; set; }

    public decimal? 七级起评金额 { get; set; }

    public string? 八级签审 { get; set; }

    public decimal? 八级起评金额 { get; set; }

    public string? 九级签审 { get; set; }

    public decimal? 九级起评金额 { get; set; }
}
