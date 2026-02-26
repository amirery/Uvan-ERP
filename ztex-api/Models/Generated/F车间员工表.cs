using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class F车间员工表
{
    public string? 编码 { get; set; }

    public string? 工厂 { get; set; }

    public string? 车间 { get; set; }

    public string? 所属部门 { get; set; }

    public string? 工序 { get; set; }

    public string? 员工姓名 { get; set; }

    public string? 检验人员 { get; set; }

    public string? 主管 { get; set; }

    /// <summary>
    /// 正常，在职、待业、在岗、离职、退休
    /// </summary>
    public string? 状态 { get; set; }

    public string? 备注 { get; set; }

    public bool? 有码 { get; set; }

    public int Id { get; set; }

    public bool? 检验标识 { get; set; }

    public string? 手机号 { get; set; }
}
