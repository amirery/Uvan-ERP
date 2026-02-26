using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 其他付款申请单签审view
{
    public string 单据名称 { get; set; } = null!;

    public string 单据号码 { get; set; } = null!;

    public string? 一级签名 { get; set; }

    public DateTime? 一级日期 { get; set; }

    public string? 二级签名 { get; set; }

    public DateTime? 二级日期 { get; set; }

    public string? 三级签名 { get; set; }

    public DateTime? 三级日期 { get; set; }

    public string? 四级签名 { get; set; }

    public DateTime? 四级日期 { get; set; }

    public string? 五级签名 { get; set; }

    public DateTime? 五级日期 { get; set; }

    public string? 签审意见 { get; set; }
}
