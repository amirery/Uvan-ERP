using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 用户数据权限表
{
    public string 姓名 { get; set; } = null!;

    public string 主表表名 { get; set; } = null!;

    public string? 主表别名 { get; set; }

    public string? 编辑对象 { get; set; }

    public string? 查看对象 { get; set; }

    public bool? 允许审批 { get; set; }

    public int Id { get; set; }
}
