using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 开票原始单据明细
{
    public string? 开票通知号 { get; set; }

    public string? 序号 { get; set; }

    public string? 增殖税发票号 { get; set; }

    public double? 发票金额 { get; set; }

    public DateTime? 开票日期 { get; set; }

    public string? 凭证号 { get; set; }

    public bool? 处理完成 { get; set; }

    public string? 说明 { get; set; }

    public int Id { get; set; }
}
