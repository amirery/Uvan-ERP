using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 工资表主表行政
{
    public string 工资单号 { get; set; } = null!;

    public DateTime? 开始日期 { get; set; }

    public DateTime? 终止日期 { get; set; }

    public decimal? 计件工资总额 { get; set; }

    public decimal? 应付工资总额 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 财务锁定 { get; set; }

    public DateTime? 生成日期 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public int Id { get; set; }

    public bool? 提交 { get; set; }

    public bool? 审批一级 { get; set; }

    public bool? 审批二级 { get; set; }

    public bool? 经理审核 { get; set; }

    public bool? 总经理审核 { get; set; }

    public decimal? 实发工资总额 { get; set; }

    public bool? 完成 { get; set; }

    public string? 签审状态 { get; set; }
}
