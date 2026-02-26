using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 价格审批表
{
    public string 价格批次 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 类型 { get; set; }

    public string? 品名简述 { get; set; }

    public string? 签审状态 { get; set; }

    public string? 制单部门 { get; set; }

    public string? 制单人 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 提交 { get; set; }

    public bool? 完成 { get; set; }

    public int Id { get; set; }
}
