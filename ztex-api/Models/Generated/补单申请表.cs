using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 补单申请表
{
    public string 补单号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 订单号 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 数量 { get; set; }

    public string? 补单原因 { get; set; }

    public string? 申请人 { get; set; }

    public string? 主管签字 { get; set; }

    public string? 责任部门签字 { get; set; }

    public string? 总经理签字 { get; set; }

    public DateTime? 总经理签字日期 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 提交 { get; set; }

    public string? 签审状态 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public int Id { get; set; }

    public bool? 完成 { get; set; }

    public string? 需补相关面附料数量 { get; set; }

    public decimal? 单价 { get; set; }

    public decimal? 金额 { get; set; }
}
