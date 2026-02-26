using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 询盘记录表
{
    public string 询盘单号 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 询盘来源 { get; set; }

    public string? 联系人 { get; set; }

    public string? 邮箱 { get; set; }

    public string? 联系方式 { get; set; }

    public string? 公司名称 { get; set; }

    public string? 公司网站 { get; set; }

    public string? 国家 { get; set; }

    public string? 采购内容 { get; set; }

    public string? 跟进时间 { get; set; }

    public string? 重要客户 { get; set; }

    public string? 跟单人 { get; set; }

    public string? 备注 { get; set; }

    public string? 部门编号 { get; set; }

    public string? 部门名称 { get; set; }

    public string? 业务员编号 { get; set; }

    public string? 业务员名称 { get; set; }

    public string? 使用人员 { get; set; }

    public bool? 打印 { get; set; }

    public string? 本公司名称 { get; set; }

    public bool? 完成 { get; set; }

    public int Id { get; set; }

    public bool? 提交 { get; set; }

    public bool? 审批一级 { get; set; }

    public bool? 审批二级 { get; set; }

    public bool? 经理审核 { get; set; }

    public bool? 总经理审核 { get; set; }
}
