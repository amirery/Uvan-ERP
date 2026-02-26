using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 生产生产数量变更通知单
{
    public string? Uuid { get; set; }

    public string? 调整编码 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 调整原因 { get; set; }

    public string? 变更描述 { get; set; }

    public double? 原生产数量 { get; set; }

    public double? 新生产数量 { get; set; }

    public double? 差异数 { get; set; }

    public bool? 提交 { get; set; }

    public string? 签审状态 { get; set; }

    public string? 所属公司 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 制单员名称 { get; set; }

    public bool? 打印 { get; set; }

    public int Id { get; set; }
}
