using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 内销应收款期初余额表
{
    public string 所属公司 { get; set; } = null!;

    public string 年月 { get; set; } = null!;

    public string 客户简称 { get; set; } = null!;

    public decimal? 期初余额 { get; set; }

    public bool? 选择 { get; set; }

    public bool? 停用 { get; set; }

    public int Id { get; set; }
}
