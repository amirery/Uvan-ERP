using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 购销合同
{
    public string 合同编号 { get; set; } = null!;

    public string? 签订地点 { get; set; }

    public DateTime? 签订时间 { get; set; }

    public string? 合同类型 { get; set; }

    public string? 外销合同号 { get; set; }

    public string? 本公司名称 { get; set; }

    public double? 合计数量 { get; set; }

    public string? 币别 { get; set; }

    public double? 汇率 { get; set; }

    public double? 合计金额 { get; set; }

    public double? 人民币金额 { get; set; }

    /// <summary>
    /// 记录最后一次的付款日期
    /// </summary>
    public DateTime? 付款日期 { get; set; }

    public string? 支付币别 { get; set; }

    public decimal? 付款金额 { get; set; }

    public string? 单位抬头 { get; set; }

    public string? 客户编号 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 客户名称 { get; set; }

    public string? 国别 { get; set; }

    public string? 城市 { get; set; }

    public string? 客户英文名称 { get; set; }

    public string? 客户地址 { get; set; }

    public string? 客户英文地址 { get; set; }

    public string? 客户法定代表人 { get; set; }

    public string? 客户委托代理人 { get; set; }

    public string? 客户电话 { get; set; }

    public string? 客户开户银行 { get; set; }

    public string? 客户账号 { get; set; }

    public string? 客户邮编 { get; set; }

    public string? 客户联系人 { get; set; }

    public string? 客户邮箱 { get; set; }

    public string? 客户传真 { get; set; }

    public string? 本公司英文名称 { get; set; }

    public string? 本公司地址 { get; set; }

    public string? 本公司英文地址 { get; set; }

    public string? 本公司法定代表人 { get; set; }

    public string? 本公司委托代理人 { get; set; }

    public string? 本公司电话 { get; set; }

    public string? 本公司传真 { get; set; }

    public string? 本公司开户银行 { get; set; }

    public string? 本公司账号 { get; set; }

    public string? 本公司邮编 { get; set; }

    public DateTime? 合同有效期起 { get; set; }

    public DateTime? 合同有效期止 { get; set; }

    public DateTime? 出货日期 { get; set; }

    public string? 验货质量报告 { get; set; }

    public string? 业务员编号 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 审批经理 { get; set; }

    public string? 部门编号 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 主管签名 { get; set; }

    public DateTime? 主管日期 { get; set; }

    public string? 主管意见 { get; set; }

    public bool? 主管审核 { get; set; }

    public string? 经理签名 { get; set; }

    public DateTime? 经理日期 { get; set; }

    public string? 经理意见 { get; set; }

    public bool? 经理审核 { get; set; }

    public string? 总经理签名 { get; set; }

    public DateTime? 总经理日期 { get; set; }

    public string? 总经理意见 { get; set; }

    public bool? 总经理审核 { get; set; }

    public bool? 审批ok { get; set; }

    public string? 正唛 { get; set; }

    public string? 产品质量要求 { get; set; }

    public string? 产品合格率 { get; set; }

    public string? 外观要求 { get; set; }

    public string? 包装 { get; set; }

    public string? 包装尺寸 { get; set; }

    public string? 包装说明 { get; set; }

    public string? 运输方式及费用 { get; set; }

    public string? 交货地点 { get; set; }

    public string? 货样 { get; set; }

    public string? 验货 { get; set; }

    public string? 验货费用 { get; set; }

    public string? 付款方式 { get; set; }

    public DateTime? 付款期限 { get; set; }

    public string? 付款方式备注 { get; set; }

    public string? 违约责任 { get; set; }

    public string? 确认回传电话 { get; set; }

    public string? 解决纠纷方式 { get; set; }

    public string? 附件 { get; set; }

    public string? 合同条款 { get; set; }

    public string? 使用人员 { get; set; }

    public bool? 打印 { get; set; }

    public string? 交货时间要求 { get; set; }

    public DateTime? 交货时间 { get; set; }

    public string? 业务提示 { get; set; }

    public bool? 忽略入库 { get; set; }

    public decimal? 退税金额 { get; set; }

    public double? 入库数量 { get; set; }

    public decimal? 入库金额 { get; set; }

    public DateTime? 入库日期 { get; set; }

    public bool? 是否需验货 { get; set; }

    public string? 侧唛名称 { get; set; }

    public string? 侧唛型号 { get; set; }

    public decimal? 付款人民币金额 { get; set; }

    public string? 供方简称 { get; set; }

    public string? 备注 { get; set; }

    public int Id { get; set; }
}
