using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 提醒设置
{
    public int 编号 { get; set; }

    public string? 提醒栏目 { get; set; }

    public string? 表名 { get; set; }

    public string? 日期字段 { get; set; }

    public string? 关键字段 { get; set; }

    public bool 需要提醒 { get; set; }

    public string? 提醒信息 { get; set; }

    public int? 调整天数 { get; set; }

    public string? 部门关联表 { get; set; }
}
