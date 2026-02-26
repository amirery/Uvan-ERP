using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class S扫码记录
{
    public string? 批次号 { get; set; }

    /// <summary>
    /// 排序条码是在产品条码前默认加上2位序号
    /// </summary>
    public string? 排序条码 { get; set; }

    public string? 流转码 { get; set; }

    public int? 件数 { get; set; }

    public string? 箱规 { get; set; }

    public string? 库位名称 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 扫码员 { get; set; }

    public string? 扫码类型 { get; set; }

    public int Id { get; set; }
}
