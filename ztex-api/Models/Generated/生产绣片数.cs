using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 生产绣片数
{
    public string? Lduuid { get; set; }

    public int? Ldid { get; set; }

    public DateTime? 排单日期 { get; set; }

    public string? 小组 { get; set; }

    public int? 排单数 { get; set; }

    public DateTime? 完成日期 { get; set; }

    public int? 完成片数 { get; set; }

    public int? 完成次品数 { get; set; }

    /// <summary>
    /// 生产入库片数=完成片数-次品数
    /// </summary>
    public int? 生产入库片数 { get; set; }

    public DateOnly? 生产出库日期 { get; set; }

    public int? 生产出库片数 { get; set; }

    public DateTime? 入库日期 { get; set; }

    public int? 入库片数 { get; set; }

    public DateTime? 出库日期 { get; set; }

    public int? 出库片数 { get; set; }

    public string? 经办人 { get; set; }

    public DateTime? 新建日期 { get; set; }

    public string? 新建人 { get; set; }

    public int Id { get; set; }
}
