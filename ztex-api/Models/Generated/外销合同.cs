using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 外销合同
{
    public string 合同号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 贸易方式 { get; set; }

    public double? 溢短装比例 { get; set; }

    public double? 折美元汇率 { get; set; }

    public double? 折人民币汇率 { get; set; }

    public double? 合计件数 { get; set; }

    public double? 总箱数 { get; set; }

    public double? 总体积 { get; set; }

    public double? 合计数量 { get; set; }

    public double? 合计金额 { get; set; }

    /// <summary>
    /// 记录最后一次收款日期
    /// </summary>
    public DateTime? 收款日期 { get; set; }

    public decimal? 收款金额 { get; set; }

    public double? 合计重量 { get; set; }

    public double? 折美元金额 { get; set; }

    public double? 折人民币金额 { get; set; }

    public double? 收购金额 { get; set; }

    public double? 保险费额 { get; set; }

    public double? 公司费用 { get; set; }

    public double? 海运运费 { get; set; }

    public double? 客户佣金 { get; set; }

    public double? 其他费用 { get; set; }

    public double? 美金费率 { get; set; }

    public decimal? 销售毛利 { get; set; }

    public string? 装箱方式 { get; set; }

    public string? 客户订单号 { get; set; }

    public string? 国别 { get; set; }

    public string? 客户编号 { get; set; }

    public string? 客户名称 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 客户联系人 { get; set; }

    public string? 客户地址 { get; set; }

    public string? 客户电话 { get; set; }

    public string? 客户传真 { get; set; }

    public string? 电子邮件 { get; set; }

    public string? 本公司名称 { get; set; }

    public string? 价格条款 { get; set; }

    public string? 付款方式 { get; set; }

    public string? 天数 { get; set; }

    public string? 付款说明 { get; set; }

    public string? 包装方式 { get; set; }

    public string? 备注 { get; set; }

    public string? 外币币别 { get; set; }

    public string? 特色 { get; set; }

    public DateTime? 装船时间 { get; set; }

    public int? 备货天数 { get; set; }

    public string? 到港日期 { get; set; }

    public string? 运输方式 { get; set; }

    public string? 起运港口 { get; set; }

    public string? 目的港口 { get; set; }

    public string? 手册号 { get; set; }

    public string? 代理公司 { get; set; }

    public string? 船唛 { get; set; }

    public string? 保险方 { get; set; }

    public string? 保险比例 { get; set; }

    public string? 险种 { get; set; }

    public string? 中间银行编号 { get; set; }

    public string? 中间银行名称 { get; set; }

    public string? 中间银行帐号 { get; set; }

    public string? 本公司开户行 { get; set; }

    public string? 受益人 { get; set; }

    public string? 补充条款 { get; set; }

    public string? 部门编号 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员编号 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 制单员部门 { get; set; }

    public string? 制单员名称 { get; set; }

    public string? 审批经理 { get; set; }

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

    public string? 使用人员 { get; set; }

    public int? 打印次数 { get; set; }

    public string? 打印内容 { get; set; }

    public string? 报价单号 { get; set; }

    public string? 合同编号 { get; set; }

    public bool? 打印 { get; set; }

    public string? 业务提示 { get; set; }

    public decimal? 退税金额 { get; set; }

    public double? Fob合计金额 { get; set; }

    public DateTime? 有效期止 { get; set; }

    public DateTime? 有效期起 { get; set; }

    public double? 采购数量 { get; set; }

    public bool? 采购完成 { get; set; }

    public string? 品名简述 { get; set; }

    public int Id { get; set; }

    public bool? 提交 { get; set; }

    public bool? 审批一级 { get; set; }

    public bool? 审批二级 { get; set; }

    public string? 订单号 { get; set; }

    public string? 审批领导 { get; set; }

    public double? 定金金额 { get; set; }

    public string? 签审状态 { get; set; }

    public string? 装箱箱型 { get; set; }

    public string? 溢短装 { get; set; }

    public string? 是否分批装运 { get; set; }

    public bool? 完成 { get; set; }
}
