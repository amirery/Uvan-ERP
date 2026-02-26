using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class SKey
{
    public string 序列号 { get; set; } = null!;

    public string? 编号 { get; set; }

    public DateTime? 领用日期 { get; set; }

    public DateTime? 有效日期 { get; set; }

    public bool? 禁用 { get; set; }

    public string? 领用人员 { get; set; }

    public bool? 锁定用户 { get; set; }

    public string? 锁定用户名 { get; set; }

    public bool? 锁定电脑 { get; set; }

    public string? 锁定电脑名称 { get; set; }

    public string? 最后使用人 { get; set; }

    public string? 机器名 { get; set; }

    public DateTime? 最后使用日期 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }
}
