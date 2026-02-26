using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 拣货订单商品明细
{
    public string Uuid { get; set; } = null!;

    public string 批次号 { get; set; } = null!;

    public string? 序号 { get; set; }

    public DateTime? 日期 { get; set; }

    public string? 拣货单号 { get; set; }

    public string? 商家备注 { get; set; }

    public string? 订单编号 { get; set; }

    public string? 商店名称 { get; set; }

    public string? 用户昵称 { get; set; }

    public string? 收货人 { get; set; }

    public string? 手机号 { get; set; }

    public string? 电话 { get; set; }

    /// <summary>
    /// E-mail
    /// </summary>
    public string? Email { get; set; }

    public string? 交易号 { get; set; }

    public string? 支付方式 { get; set; }

    public string? 快递方式 { get; set; }

    public string? 运费 { get; set; }

    public string? 邮编 { get; set; }

    public string? 其他折扣 { get; set; }

    public string? 商品名称 { get; set; }

    public string? 商品条形码 { get; set; }

    public string? 货号 { get; set; }

    public string? 颜色代码 { get; set; }

    /// <summary>
    /// 颜色名称
    /// </summary>
    public string? 颜色名称 { get; set; }

    public string? 尺码代码 { get; set; }

    public string? 尺码名称 { get; set; }

    public string? 单价 { get; set; }

    public string? 标准价 { get; set; }

    public string? 均摊金额 { get; set; }

    public string? 数量 { get; set; }

    public string? 客户留言 { get; set; }

    public string? 订单备注 { get; set; }

    public string? 图案 { get; set; }

    public string? 尺寸 { get; set; }

    public string? 工艺 { get; set; }

    public string? 物流单号 { get; set; }

    public string? 货架 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员名称 { get; set; }

    public bool? 提交 { get; set; }

    public string? 签审状态 { get; set; }

    public string? 所属公司 { get; set; }

    public bool? 打印 { get; set; }

    public DateTime? 更新日期 { get; set; }

    public bool? 已完成 { get; set; }

    public int Id { get; set; }
}
