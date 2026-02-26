using Microsoft.EntityFrameworkCore;
using ZtexApi.Models;

namespace ZtexApi.Data;

/// <summary>
/// EF Core DbContext
/// 注意：表名和列名为中文，使用 HasColumnName() 映射为英文属性名
/// 建议用 dotnet ef dbcontext scaffold 命令从数据库自动生成此文件：
///   dotnet ef dbcontext scaffold "连接字符串" Microsoft.EntityFrameworkCore.SqlServer
///     --output-dir Models --context ZtexDbContext --no-onconfiguring --force
/// </summary>
public class ZtexDbContext : DbContext
{
    public ZtexDbContext(DbContextOptions<ZtexDbContext> options) : base(options) { }

    // 用户表
    public DbSet<UserEntity> Users { get; set; }

    // 签核记录表
    public DbSet<ApprovalRecord> ApprovalRecords { get; set; }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        // 用户表
        modelBuilder.Entity<UserEntity>(e =>
        {
            e.ToTable("用户表");
            e.HasKey(x => x.UserId);
            e.Property(x => x.UserId).HasColumnName("用户编号").HasMaxLength(20);
            e.Property(x => x.UserName).HasColumnName("用户名").HasMaxLength(50);
            e.Property(x => x.Password).HasColumnName("密码").HasMaxLength(100);
            e.Property(x => x.DeptCode).HasColumnName("部门编号").HasMaxLength(20);
            e.Property(x => x.DeptName).HasColumnName("部门名称").HasMaxLength(50);
            e.Property(x => x.Job).HasColumnName("工作职责").HasMaxLength(2);
            e.Property(x => x.ManType).HasColumnName("人员类型");
            e.Property(x => x.MenuRights).HasColumnName("菜单权限").HasMaxLength(4000);
            e.Property(x => x.BindFactory).HasColumnName("绑定工厂").HasMaxLength(100);
            e.Property(x => x.KhJcList).HasColumnName("客户简称列表").HasMaxLength(2000);
            e.Property(x => x.CompanyCode).HasColumnName("公司代码").HasMaxLength(10);
            e.Property(x => x.IsActive).HasColumnName("是否启用");
        });

        // 签核记录表
        modelBuilder.Entity<ApprovalRecord>(e =>
        {
            e.ToTable("签核记录表");
            e.HasKey(x => x.Id);
            e.Property(x => x.Id).HasColumnName("ID");
            e.Property(x => x.BillType).HasColumnName("单据类型").HasMaxLength(20);
            e.Property(x => x.BillNo).HasColumnName("单据编号").HasMaxLength(40);
            e.Property(x => x.Level).HasColumnName("签核级别");
            e.Property(x => x.ApproverCode).HasColumnName("签核人编号").HasMaxLength(20);
            e.Property(x => x.ApproverName).HasColumnName("签核人名称").HasMaxLength(50);
            e.Property(x => x.Result).HasColumnName("签核结果").HasMaxLength(10);
            e.Property(x => x.Comment).HasColumnName("签核意见").HasMaxLength(500);
            e.Property(x => x.ApprovedAt).HasColumnName("签核时间");
        });
    }
}
