using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 产品表花型图片库
{
    public string 花型编号 { get; set; } = null!;

    public string? 类型 { get; set; }

    public string? 花型中文名称 { get; set; }

    public string? 花型英文名称 { get; set; }

    public byte[]? 花型图片 { get; set; }

    public byte[]? 产品图1 { get; set; }

    public byte[]? 产品图2 { get; set; }

    public byte[]? 彩卡图 { get; set; }

    public int Id { get; set; }

    public string? 客户简称 { get; set; }

    public string? 花型类型 { get; set; }

    public string? 印花方式 { get; set; }

    public string? 印花工厂 { get; set; }

    public string? 经纬向 { get; set; }

    public string? 开版尺寸 { get; set; }

    public string? 开版颜色 { get; set; }

    public string? 是否开版 { get; set; }

    public string? 开版时间 { get; set; }

    public bool? 打印 { get; set; }

    public string? Hxmd5 { get; set; }
}
