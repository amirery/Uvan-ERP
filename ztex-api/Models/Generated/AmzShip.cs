using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class AmzShip
{
    public string Shipuuid { get; set; } = null!;

    public string? 发货批次 { get; set; }

    public int? 行号 { get; set; }

    public DateTime? 出货日期 { get; set; }

    public string? Fnsku { get; set; }

    public string? Sku { get; set; }

    public string? 品名 { get; set; }

    public int? 箱数 { get; set; }

    public bool? 是否在仓 { get; set; }

    public int? 单箱数量 { get; set; }

    public int? 出货数量 { get; set; }

    public string? 发货人 { get; set; }

    public int? 已匹配数量 { get; set; }

    public int? 剩余数量 { get; set; }

    public bool? 匹配完成 { get; set; }

    public DateTime? 更新时间 { get; set; }

    public DateTime? 新建时间 { get; set; }

    public string? 更新人 { get; set; }

    public string? 新建人 { get; set; }

    public string? Sheet名称 { get; set; }

    public string? 备注 { get; set; }

    public string? 出货详情 { get; set; }

    public int Id { get; set; }
}
