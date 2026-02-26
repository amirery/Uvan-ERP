using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 预算单明细
{
    public string? 预算单号 { get; set; }

    public string? 序号 { get; set; }

    public string? 部门 { get; set; }

    public string? 责任人 { get; set; }

    public string? 费用项目 { get; set; }

    public string? 币别 { get; set; }

    public decimal? 费用金额 { get; set; }

    public string? 备注 { get; set; }

    public bool? 经理审批 { get; set; }

    public string? 经理签名 { get; set; }

    public DateTime? 经理日期 { get; set; }

    public bool? 总经理审批 { get; set; }

    public string? 总经理签名 { get; set; }

    public DateTime? 总经理日期 { get; set; }

    public int Id { get; set; }

    public string? 所属公司 { get; set; }
}
