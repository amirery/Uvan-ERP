using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 生产跟踪单
{
    public string? 部门名称 { get; set; }

    public string 订单号 { get; set; } = null!;

    public string? 生产传递单号 { get; set; }

    public string? 产品名称 { get; set; }

    public string? 数量 { get; set; }

    public string? 评审交期 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 操作人 { get; set; }

    public string? 跟单员 { get; set; }

    public string? 验货时间 { get; set; }

    public string? 装柜送货时间 { get; set; }

    public string? 船期 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 客户订单号 { get; set; }

    public string? 生产工厂 { get; set; }

    public string? 质检跟单人员 { get; set; }

    public string? 裁剪 { get; set; }

    public string? 缝制 { get; set; }

    public string? 成箱 { get; set; }

    public string? 面料到位期 { get; set; }

    public string? 外彩到位期 { get; set; }

    public string? 商标到位期 { get; set; }

    public string? 彩卡到位期 { get; set; }

    public string? 包装袋到位期 { get; set; }

    public string? 纸箱到位期 { get; set; }

    public string? 面料 { get; set; }

    public string? 出货状态 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }
}
