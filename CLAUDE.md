# ZTEX ERP 项目配置

## 权限设置
此项目为本地开发环境，允许自动执行所有工具操作，无需每次确认。

## 项目说明
- Delphi ERP 迁移到 Web 端项目
- 前端：`ztex-web/`（React 18 + TypeScript）
- 后端：`ztex-api/`（ASP.NET Core + C#）
- 数据库：SQL Server LocalDB（本地测试）

## 常用命令
```bash
# 启动前端
cd ztex-web && npm run dev

# 启动后端（PowerShell）
powershell -File run-api.ps1

# 运行 SQL 脚本
powershell -File run-sql.ps1 -sqlFile xxx.sql
```
