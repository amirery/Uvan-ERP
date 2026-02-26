using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 装运记录
{
    public DateTime 登记日期 { get; set; }

    public string? 合同号 { get; set; }

    public string? 发票号码 { get; set; }

    public string? 工型 { get; set; }

    public int? 数量 { get; set; }

    public int? 实箱数 { get; set; }

    public int? 短溢装 { get; set; }

    public bool? 是否处理 { get; set; }

    public int? 配件箱数 { get; set; }

    public DateTime? 进仓 { get; set; }

    public DateTime? 拖柜 { get; set; }

    public DateTime? 船期 { get; set; }

    public string? 目的港 { get; set; }

    public string? 提单号 { get; set; }

    public DateTime? 提单日期 { get; set; }

    public bool? 提单是否寄出 { get; set; }

    public string? 传真 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }
}
