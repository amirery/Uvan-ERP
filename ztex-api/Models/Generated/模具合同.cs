using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 模具合同
{
    public string? 合同抬头 { get; set; }

    public string 合同编号 { get; set; } = null!;

    public string? 甲方名称 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 甲方代表 { get; set; }

    public DateTime? 甲方日期 { get; set; }

    public string? 乙方名称 { get; set; }

    public string? 乙方代表 { get; set; }

    public DateTime? 乙方日期 { get; set; }

    public string? 详细内容 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 业务员编号 { get; set; }

    public string? 部门编号 { get; set; }

    public string? 部门名称 { get; set; }

    public int Id { get; set; }

    public string? 合同类型 { get; set; }
}
