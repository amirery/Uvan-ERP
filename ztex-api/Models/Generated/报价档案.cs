using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 报价档案
{
    public string 报价单号 { get; set; } = null!;

    public DateTime? 业务录入日期 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 国别 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 报价产品 { get; set; }

    public bool? 报价完毕 { get; set; }

    public string? 采购可报价人员 { get; set; }

    public string? 采购部门 { get; set; }

    public string? 采购人员 { get; set; }

    public DateTime? 采购最新报价日期 { get; set; }

    public bool? 隐藏提示 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }
}
