# ZTEX ERP Web 版

Delphi 客户端迁移至 Web 端项目。

## 目录结构

```
ERP/
├── ztex-web/          # React 18 前端（Vite + Ant Design）
├── ztex-api/          # ASP.NET Core 8 后端（C# + EF Core + SQL Server）
├── ZTEXSource/        # 原 Delphi 源码（参考）
└── ZtexDBscript.sql   # 数据库 DDL
```

## 环境要求

| 工具 | 版本 | 下载 |
|---|---|---|
| Node.js | 18+ | https://nodejs.org |
| .NET SDK | 8.0 | https://dot.net/download |
| SQL Server | 2014+ | 使用现有服务器 |

## 快速启动

### 1. 配置数据库连接

编辑 `ztex-api/appsettings.json`，修改连接字符串：
```json
"DefaultConnection": "Server=YOUR_SERVER;Database=ZTEX;User Id=sa;Password=YOUR_PWD;TrustServerCertificate=True;"
```

### 2. 生成 EF Core 模型（从现有数据库，运行一次即可）

```bash
cd ztex-api
dotnet ef dbcontext scaffold "你的连接字符串" Microsoft.EntityFrameworkCore.SqlServer \
  --output-dir Models/Generated --context ZtexDbContext --no-onconfiguring --force
```

### 3. 启动后端

```bash
cd ztex-api
dotnet run
# 后端运行在 http://localhost:5000
# Swagger: http://localhost:5000/swagger
```

### 4. 启动前端

```bash
cd ztex-web
npm install
npm run dev
# 前端运行在 http://localhost:5173
```

## Phase 0 已完成

- [x] React 18 + TypeScript 前端骨架（Vite）
- [x] Ant Design 5 + AG Grid 集成
- [x] 路由配置（react-router-dom）
- [x] JWT 认证 store（Zustand）
- [x] 权限 Hook（usePermission，对应 Values.HasRight）
- [x] Axios 客户端（自动刷新 token）
- [x] 登录页面
- [x] 主布局（侧边栏 + 菜单导航）
- [x] BillListPage 基础组件（替代所有 TFrmBaseMng）
- [x] ApprovalPanel 签核组件（替代 TFrameSignRS）
- [x] ASP.NET Core 8 后端骨架
- [x] JWT 认证服务（兼容 Delphi MD5 密码）
- [x] 权限服务（PermissionService）
- [x] 单据号生成服务（SequenceService，防并发重号）
- [x] 签核流程服务（ApprovalService）
- [x] 客户范围中间件（CustomerScopeMiddleware）

## 下一步（Phase 1）

安装 .NET SDK 后，运行 EF Core Scaffold 自动生成 330+ 张表的模型类，
然后开始实现用户管理模块（/admin/users）。
