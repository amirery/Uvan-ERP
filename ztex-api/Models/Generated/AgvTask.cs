using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class AgvTask
{
    /// <summary>
    /// 多任务组号
    /// </summary>
    public string? GroupId { get; set; }

    /// <summary>
    /// 请求时间戳
    /// </summary>
    public DateTime? MsgTime { get; set; }

    /// <summary>
    /// 任务编号
    /// </summary>
    public string TaskId { get; set; } = null!;

    /// <summary>
    /// 任务类型
    /// </summary>
    public int? TaskType { get; set; }

    /// <summary>
    /// 优先级
    /// </summary>
    public int? PriorityCode { get; set; }

    /// <summary>
    /// 任务库区
    /// </summary>
    public string? District { get; set; }

    /// <summary>
    /// 容器类型
    /// </summary>
    public int? ContainerType { get; set; }

    /// <summary>
    /// 容器编号
    /// </summary>
    public string? BarCode { get; set; }

    /// <summary>
    /// 起点点位
    /// </summary>
    public string? StartNode { get; set; }

    /// <summary>
    /// 起点区域
    /// </summary>
    public int? FromArea { get; set; }

    /// <summary>
    /// 终点点位
    /// </summary>
    public string? EndNode { get; set; }

    /// <summary>
    /// 终点区域
    /// </summary>
    public int? ToArea { get; set; }

    /// <summary>
    /// 指定层数
    /// </summary>
    public int? Layer { get; set; }

    /// <summary>
    /// 返回码
    /// </summary>
    public int? Rsvcode { get; set; }

    /// <summary>
    /// 返回时间戳
    /// </summary>
    public DateTime? RsvreportTime { get; set; }

    /// <summary>
    /// 请求响应结果
    /// </summary>
    public bool? Rsvsuccess { get; set; }

    /// <summary>
    /// 返回的多任务组号
    /// </summary>
    public string? RsvgroupId { get; set; }

    /// <summary>
    /// 返回的任务编号
    /// </summary>
    public string? RsvtaskId { get; set; }

    /// <summary>
    /// 请求结果
    /// </summary>
    public int? ReturnStatus { get; set; }

    public string? RsvText { get; set; }

    /// <summary>
    /// 是否是定时任务
    /// </summary>
    public bool? IsTimed { get; set; }

    /// <summary>
    /// 计划执行时间 
    /// </summary>
    public DateTime? PlanTime { get; set; }

    /// <summary>
    /// 定时是否已执行
    /// </summary>
    public bool? IsOk { get; set; }

    /// <summary>
    /// 执行时间
    /// </summary>
    public DateTime? ExecTime { get; set; }

    public string? SiteCode { get; set; }

    public string? RackNo { get; set; }

    public int? Vid { get; set; }

    public int? Height { get; set; }

    public long? ReportTime { get; set; }

    public int? TaskStatus { get; set; }

    public string? StatusHis { get; set; }

    /// <summary>
    /// 异常结果描述
    /// </summary>
    public string? ReturnInfo { get; set; }

    public string? ErrCode { get; set; }

    public int? ErrType { get; set; }

    public int Id { get; set; }
}
