using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 备料申请表
{
    public string? 备料申请号 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 品名简述 { get; set; }

    public string? 数量 { get; set; }

    public string? 申请备料原因 { get; set; }

    public string? 业务员 { get; set; }

    public string? 业务主管签名 { get; set; }

    public string? 供应部签名 { get; set; }

    public string? 总经理签名 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 提交 { get; set; }

    public string? 签审状态 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public int Id { get; set; }

    public bool? 完成 { get; set; }
}
