using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 备料申请表明细
{
    public string 备料申请号 { get; set; } = null!;

    public string 序号 { get; set; } = null!;

    public string? 时间 { get; set; }

    public string? 面料名称 { get; set; }

    public string? 克重 { get; set; }

    public string? 门幅 { get; set; }

    public string? 颜色或坯布 { get; set; }

    public string? 助剂 { get; set; }

    public string? 特殊工艺 { get; set; }

    public string? 数量 { get; set; }

    public DateTime? 交期 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }
}
