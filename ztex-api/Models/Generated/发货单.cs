using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 发货单
{
    public string? 发货单号 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 客户名称 { get; set; }

    public string? 收货地址 { get; set; }

    public string? 品牌 { get; set; }

    public string? 业务员 { get; set; }

    public double? 出货箱数 { get; set; }

    public DateTime? 出货日期 { get; set; }

    public string? 商品描述 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 制单员名称 { get; set; }

    public string? 公司抬头 { get; set; }

    public string? 使用人员 { get; set; }

    public bool? 打印 { get; set; }

    public bool? 提交 { get; set; }

    public string? 签审状态 { get; set; }

    public bool? 完成 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }
}
