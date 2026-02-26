using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 面料出入库报表
{
    public DateTime? 日期 { get; set; }

    public string? 类型 { get; set; }

    public string? 出入库 { get; set; }

    public string? 单位 { get; set; }

    public string? 绑定订单号 { get; set; }

    public string? 订单号 { get; set; }

    public string? 完整订单号 { get; set; }

    public string? 品名 { get; set; }

    public string? 门幅 { get; set; }

    public string? 颜色或花型 { get; set; }

    public decimal? 出库匹数 { get; set; }

    public decimal? 出库米数 { get; set; }

    public decimal? 单价 { get; set; }

    public decimal? 金额 { get; set; }

    public string? 备注 { get; set; }

    public DateTime? 新建日期 { get; set; }

    public string? 新建人 { get; set; }

    public string? 文件名 { get; set; }

    public string? 修改记录 { get; set; }

    public bool? 已绑定 { get; set; }

    public int Id { get; set; }
}
