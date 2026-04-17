using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.EntityFrameworkCore;
using Microsoft.IdentityModel.Tokens;
using System.Text;
using ZtexApi.Data;
using ZtexApi.Middleware;
using ZtexApi.Models.Generated;
using ZtexApi.Services;

var builder = WebApplication.CreateBuilder(args);

var connStr = builder.Configuration.GetConnectionString("DefaultConnection");

// 主 DbContext（Scaffold 自动生成，包含全部 454 张表）
builder.Services.AddDbContext<ZtexScaffoldContext>(options =>
    options.UseSqlServer(connStr, o => o.UseCompatibilityLevel(100)));

// 兼容旧手写 DbContext（包含自定义实体，逐步迁移）
builder.Services.AddDbContext<ZtexDbContext>(options =>
    options.UseSqlServer(connStr, o => o.UseCompatibilityLevel(100)));

// JWT 认证
var jwtKey = builder.Configuration["Jwt:Key"]
    ?? throw new InvalidOperationException("Jwt:Key not configured");
builder.Services.AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
    .AddJwtBearer(options =>
    {
        options.TokenValidationParameters = new TokenValidationParameters
        {
            ValidateIssuer = true,
            ValidateAudience = true,
            ValidateLifetime = true,
            ValidateIssuerSigningKey = true,
            ValidIssuer = builder.Configuration["Jwt:Issuer"],
            ValidAudience = builder.Configuration["Jwt:Audience"],
            IssuerSigningKey = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(jwtKey)),
            ClockSkew = TimeSpan.Zero,
        };
    });

builder.Services.AddAuthorization();

// 服务注册
builder.Services.AddScoped<AuthService>();
builder.Services.AddScoped<PermissionService>();
builder.Services.AddScoped<SequenceService>();
builder.Services.AddScoped<ApprovalService>();
builder.Services.AddScoped<UserService>();
builder.Services.AddScoped<CustomerService>();
builder.Services.AddScoped<SalesContractService>();
builder.Services.AddScoped<CgjghtService>();
builder.Services.AddScoped<XshtService>();
builder.Services.AddScoped<XjdService>();
builder.Services.AddScoped<CgsqService>();
builder.Services.AddScoped<GysbjService>();
builder.Services.AddScoped<PayreqService>();
builder.Services.AddScoped<RkService>();
builder.Services.AddScoped<CkService>();
builder.Services.AddScoped<BalanceService>();
builder.Services.AddScoped<CtdService>();
builder.Services.AddScoped<WgdService>();
builder.Services.AddScoped<PmcService>();
builder.Services.AddScoped<BankService>();
builder.Services.AddScoped<PayrecService>();
builder.Services.AddScoped<KpService>();
builder.Services.AddScoped<FpService>();
builder.Services.AddScoped<FhdService>();
builder.Services.AddScoped<QcService>();
builder.Services.AddScoped<AmzOrderService>();
builder.Services.AddScoped<AmzSkuService>();
builder.Services.AddScoped<AmzShipService>();
builder.Services.AddScoped<ShoukuanService>();
builder.Services.AddScoped<FhsqdService>();
builder.Services.AddScoped<KhgzService>();
builder.Services.AddScoped<BankhzbService>();
builder.Services.AddScoped<CpckdService>();
builder.Services.AddScoped<CprkdService>();
builder.Services.AddScoped<WfjgdService>();
builder.Services.AddScoped<MljhService>();
builder.Services.AddScoped<FljhService>();
builder.Services.AddScoped<MldgService>();
builder.Services.AddScoped<FlcgService>();
builder.Services.AddScoped<CpjgService>();
builder.Services.AddScoped<KufengService>();
builder.Services.AddScoped<DzService>();
builder.Services.AddScoped<YpkfdService>();
builder.Services.AddScoped<JhService>();
builder.Services.AddScoped<FpfyService>();
builder.Services.AddScoped<CbhzService>();
builder.Services.AddScoped<YszkService>();
builder.Services.AddScoped<YfzkService>();
builder.Services.AddScoped<WlbmService>();
builder.Services.AddScoped<HxkService>();
builder.Services.AddScoped<GysService>();
builder.Services.AddScoped<FcodeService>();
builder.Services.AddScoped<GsthService>();
builder.Services.AddScoped<FhjhService>();
builder.Services.AddScoped<DdpsbService>();
builder.Services.AddScoped<EmployeeService>();
builder.Services.AddScoped<DdhService>();
builder.Services.AddScoped<RwService>();
builder.Services.AddScoped<BgdService>();
builder.Services.AddScoped<RksmService>();
builder.Services.AddScoped<SmqdService>();

// Redis（可选，如果未配置则跳过）
var redisConn = builder.Configuration.GetConnectionString("Redis");
if (!string.IsNullOrEmpty(redisConn))
{
    builder.Services.AddStackExchangeRedisCache(opts => opts.Configuration = redisConn);
}

builder.Services.AddControllers();
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();

// CORS（开发环境允许前端访问）
builder.Services.AddCors(options =>
{
    options.AddPolicy("DevCors", policy =>
        policy.WithOrigins("http://localhost:5173", "http://localhost:5174", "http://localhost:5175")
              .AllowAnyHeader()
              .AllowAnyMethod()
              .AllowCredentials());
});

var app = builder.Build();

// 开发/生产都启用 Swagger（方便测试）
app.UseSwagger();
app.UseSwaggerUI();

if (app.Environment.IsDevelopment())
{
    app.UseDeveloperExceptionPage();
    app.UseCors("DevCors");
}
else
{
    // 生产环境统一错误格式
    app.UseExceptionHandler("/error");
}

app.UseAuthentication();
app.UseAuthorization();
app.UseMiddleware<CustomerScopeMiddleware>();
app.MapControllers();

app.Run();
