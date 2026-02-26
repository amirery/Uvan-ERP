using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 价格审批表明细view
{
    public string 价格批次 { get; set; } = null!;

    public DateTime? 日期 { get; set; }

    public string? 类型 { get; set; }

    public string? 客户简称 { get; set; }

    public string? 产品编号 { get; set; }

    public string? 客户产品编号 { get; set; }

    public string? 产品英文名称 { get; set; }

    public string? 产品中文名称 { get; set; }

    public string? 产品规格 { get; set; }

    public string? 颜色 { get; set; }

    public string? 单位 { get; set; }

    public string? 币别 { get; set; }

    public decimal? 单价 { get; set; }

    public string? 备注 { get; set; }

    public string? 签审状态 { get; set; }

    public string? 制单部门 { get; set; }

    public string? 制单人 { get; set; }

    public DateTime? 新建日期 { get; set; }

    public DateTime? 更新日期 { get; set; }

    public string? 更新人 { get; set; }

    public string? 可编辑人 { get; set; }

    public string? 历史价格 { get; set; }

    public string Uuid { get; set; } = null!;

    public int Id { get; set; }
}
