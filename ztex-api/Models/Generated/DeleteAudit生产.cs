using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class DeleteAudit生产
{
    public long AuditId { get; set; }

    public string TableName { get; set; } = null!;

    public string DeletedRecordId { get; set; } = null!;

    public string? ClientIp { get; set; }

    public string? HostName { get; set; }

    public string? LoginName { get; set; }

    public string? ProgramName { get; set; }

    public DateTime? DeleteTime { get; set; }

    public string? 订单号 { get; set; }

    public string? 生产码 { get; set; }

    public string? 工序名称 { get; set; }

    public string? 生产人员 { get; set; }

    public double? 报工数量 { get; set; }

    public DateTime? 生产日期 { get; set; }

    public string? OriginalData { get; set; }
}
