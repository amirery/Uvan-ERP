using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

/// <summary>
/// 各表的SysID字段的历史值
/// </summary>
public partial class SysIdhi
{
    /// <summary>
    /// SysID所属表名
    /// </summary>
    public string TblName { get; set; } = null!;

    /// <summary>
    /// 该表的SysID记录
    /// </summary>
    public string SysId { get; set; } = null!;

    /// <summary>
    /// 创建时间
    /// </summary>
    public DateTime? CrDate { get; set; }

    /// <summary>
    /// 创建主机
    /// </summary>
    public string? CrHost { get; set; }

    public int Id { get; set; }
}
