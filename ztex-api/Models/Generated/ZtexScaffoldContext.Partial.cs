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
    }
}
