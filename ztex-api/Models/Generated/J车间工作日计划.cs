using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class J车间工作日计划
{
    public string Uuid { get; set; } = null!;

    public string? Lduuid { get; set; }

    public string? 批次号 { get; set; }

    public DateTime? 日期 { get; set; }

    public int? 项号 { get; set; }

    public string? 订单号 { get; set; }

    public string? 小组 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 中文名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 颜色 { get; set; }

    public string? 产品款式 { get; set; }

    public string? 产品条码 { get; set; }

    public int? 数量 { get; set; }

    public int? 产量 { get; set; }

    public int? 当天绣片排产数 { get; set; }

    public string? 拉链颜色 { get; set; }

    public string? 商标 { get; set; }

    public string? 商标2 { get; set; }

    public string? 商标3 { get; set; }

    public string? 商标4 { get; set; }

    public string? 线号 { get; set; }

    public string? 柬语小组 { get; set; }

    public string? 柬语名称 { get; set; }

    public string? 柬语颜色 { get; set; }

    public string? 柬语拉链颜色 { get; set; }

    public string? 柬语商标 { get; set; }

    public DateTime? 新建日期 { get; set; }

    public string? 制单员名称 { get; set; }

    public string? 制单员部门 { get; set; }

    public DateTime? 更新日期 { get; set; }

    public string? 更新人 { get; set; }

    public string? 签审状态 { get; set; }

    public bool? 提交 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 完成 { get; set; }

    public int Id { get; set; }
}
