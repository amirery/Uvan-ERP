using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class 工资表明细
{
    public string 工资单号 { get; set; } = null!;

    public string 所属部门 { get; set; } = null!;

    public string 姓名 { get; set; } = null!;

    public int? 部门编码 { get; set; }

    public int? 员工编码 { get; set; }

    /// <summary>
    /// 显示序号
    /// </summary>
    public string? 序号 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 计件工资 { get; set; }

    public double? 浮动工资 { get; set; }

    public double? 合计 { get; set; }

    public double? 计时工资 { get; set; }

    public double? 总工时 { get; set; }

    /// <summary>
    /// 0
    /// </summary>
    public double? 出勤天数 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 基本工资 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 加班工资 { get; set; }

    /// <summary>
    /// 0
    /// </summary>
    public double? 加班天数 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 加班补贴 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 岗位津贴 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 全勤奖 { get; set; }

    /// <summary>
    /// 0
    /// </summary>
    public double? 夜餐天数 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 夜餐补贴 { get; set; }

    /// <summary>
    /// 0
    /// </summary>
    public double? 工伤天数 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 工伤补贴 { get; set; }

    /// <summary>
    /// 0
    /// </summary>
    public double? 出差天数 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 出差补贴 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 住宿补贴 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 带班费 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 补上月 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 高温补贴 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 车票 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 餐费补贴 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 应付工资 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 未打卡 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 旷工金额 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 补卡费 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 其他扣款 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 车票代扣 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 水电费 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 社保 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 个税 { get; set; }

    /// <summary>
    /// 0.00
    /// </summary>
    public double? 实发工资 { get; set; }

    public int Id { get; set; }

    public double? 调整计件工资 { get; set; }

    public double? 调整后计时工资 { get; set; }

    public double? 正常计件工资 { get; set; }
}
