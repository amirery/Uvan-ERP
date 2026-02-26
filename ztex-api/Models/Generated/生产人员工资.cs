using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 生产人员工资
{
    public string? 生产日 { get; set; }

    public string? 所属部门 { get; set; }

    public string? 生产人员 { get; set; }

    /// <summary>
    /// 类型:日月年
    /// </summary>
    public string? 类型 { get; set; }

    public decimal? 工资 { get; set; }

    public DateTime? 计算日期 { get; set; }

    public int Id { get; set; }
}
