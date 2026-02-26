using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 生产生产任务
{
    public string Uuid { get; set; } = null!;

    public string? 生产工序 { get; set; }

    public int? 条码数 { get; set; }

    public int? 打印数 { get; set; }

    public int Id { get; set; }
}
