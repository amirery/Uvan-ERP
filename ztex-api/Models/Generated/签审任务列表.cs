using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 签审任务列表
{
    public string 任务id { get; set; } = null!;

    public string 单据名称 { get; set; } = null!;

    public string 实体表名 { get; set; } = null!;

    public string 单据主键 { get; set; } = null!;

    public string 单据号码 { get; set; } = null!;

    public string? 订单号 { get; set; }

    public decimal? 金额 { get; set; }

    public string? 签审摘要 { get; set; }

    public int? 签审级别 { get; set; }

    public DateTime? 申请日期 { get; set; }

    public string? 申请人 { get; set; }

    public string? 当前主审人 { get; set; }

    public bool? 是否已审 { get; set; }

    public DateTime? 签审日期 { get; set; }

    public string? 签审签名 { get; set; }

    public string? 签审结论 { get; set; }

    public string? 签审意见 { get; set; }

    public bool? 已删除 { get; set; }

    public int Id { get; set; }

    public bool? 提交 { get; set; }

    public string? 备注 { get; set; }

    public bool? 完成 { get; set; }

    public bool? 选择 { get; set; }

    public string? 币别 { get; set; }

    public DateTime? 更新时间 { get; set; }

    public string? 服务器地区 { get; set; }

    public double? 数量 { get; set; }
}
