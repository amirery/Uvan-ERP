using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 生产传递单明细条码数view
{
    public string 生产传递单号 { get; set; } = null!;

    public int? 产品条码数 { get; set; }

    public int? 箱规条码数 { get; set; }

    public int? 彩卡条码数 { get; set; }

    public int? 中包条码数 { get; set; }

    public int? 备注数 { get; set; }
}
