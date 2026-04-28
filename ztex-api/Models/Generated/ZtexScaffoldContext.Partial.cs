using Microsoft.EntityFrameworkCore;

namespace ZtexApi.Models.Generated;

public partial class ZtexScaffoldContext
{
    partial void OnModelCreatingPartial(ModelBuilder modelBuilder)
    {
        // Same table cannot have two Identity columns in EF mapping.
        modelBuilder.Entity<订单执行情况已完毕>()
            .Property(e => e.SysId)
            .ValueGeneratedNever();

        // 订单号表存在数据库触发器，禁用 SQL Server OUTPUT 子句以避免 SaveChanges 失败。
        modelBuilder.Entity<订单号表>()
            .ToTable(tb => tb.UseSqlOutputClause(false));
    }
}
