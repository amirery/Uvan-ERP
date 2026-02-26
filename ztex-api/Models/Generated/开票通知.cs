using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 开票通知
{
    public string 开票通知号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 工厂编号 { get; set; }

    public string? 工厂简称 { get; set; }

    public string? 工厂名称 { get; set; }

    public string? 工厂联系人 { get; set; }

    public string? 工厂电话 { get; set; }

    public string? 工厂传真 { get; set; }

    public string? 公司抬头 { get; set; }

    public string? 开票抬头 { get; set; }

    public string? 币别 { get; set; }

    public string? 发票号 { get; set; }

    public int? 开票份数 { get; set; }

    public bool? 是否已付过货款 { get; set; }

    public bool? 是否已收汇 { get; set; }

    public string? 业务员 { get; set; }

    public string? 制单员 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 邮寄地址 { get; set; }

    public string? 特别备注 { get; set; }

    public double? 开票差额 { get; set; }

    public bool? 需审批 { get; set; }

    public bool? 经理审批 { get; set; }

    public string? 经理签名 { get; set; }

    public DateTime? 经理日期 { get; set; }

    public string? 经理意见 { get; set; }

    public bool? 总经理审批 { get; set; }

    public string? 总经理签名 { get; set; }

    public DateTime? 总经理日期 { get; set; }

    public string? 总经理意见 { get; set; }

    public bool? 锁定 { get; set; }

    public int Id { get; set; }

    public double? 开票总金额 { get; set; }

    public string? 开票备注 { get; set; }

    public double? 扣款总金额 { get; set; }

    public double? 付款总金额 { get; set; }

    public double? 应付帐款 { get; set; }

    public decimal? 收汇差额 { get; set; }

    public bool? 处理完成 { get; set; }
}
