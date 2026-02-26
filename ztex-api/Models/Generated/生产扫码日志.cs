using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 生产扫码日志
{
    public string? CodeUuid { get; set; }

    public DateTime? ScanDate { get; set; }

    public string? RemoteIp { get; set; }

    public int? RemotePort { get; set; }

    public string? Qrcode { get; set; }

    public string? 类型 { get; set; }

    public bool? 已处理 { get; set; }

    public string? 处理状态 { get; set; }

    public DateTime? 处理时间 { get; set; }

    public string? 扫码人 { get; set; }

    public string? 所属部门 { get; set; }

    public string? 工厂 { get; set; }

    public string? 车间 { get; set; }

    public string? 订单号 { get; set; }

    public string? 生产码 { get; set; }

    public string? 工序名称 { get; set; }

    public int? 本包数量 { get; set; }

    public bool? 无效扫码 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }

    public string? GunId { get; set; }
}
