# ZTEX ERP Web 版

Delphi 客户端迁移至 Web 端项目。

## 目录结构

```
ERP/
├── ztex-web/          # React 18 前端（Vite + Ant Design）
├── ztex-api/          # ASP.NET Core 后端（C# + EF Core + SQL Server）
├── ztex-api.Tests/    # 后端单元测试（xUnit + FluentAssertions）
├── ZTEXSource/        # 原 Delphi 源码（参考）
└── ZtexDBscript.sql   # 数据库 DDL
```

## 环境要求

| 工具 | 版本 |
|---|---|
| Node.js | 18+ |
| .NET SDK | 9.0 |
| SQL Server | 2014+ |

## 快速启动

### 1. 配置数据库连接

编辑 `ztex-api/appsettings.json`：
```json
"DefaultConnection": "Server=YOUR_SERVER;Database=ZTEX;User Id=sa;Password=YOUR_PWD;TrustServerCertificate=True;"
```

### 2. 启动后端

```bash
cd ztex-api
dotnet run
# 后端：http://localhost:5000
# Swagger：http://localhost:5000/swagger
```

### 3. 启动前端

```bash
cd ztex-web
npm install
npm run dev
# 前端：http://localhost:5173
```

### 4. 运行单元测试

```bash
dotnet test ztex-api.Tests/ztex-api.Tests.csproj -c Release
```

---

## 已实现模块

### 销售管理

| 模块 | 路由 | 服务 |
|---|---|---|
| 订单号申请 | `sales/ddh` | `DdhService` |
| 外销合同 | `sales/wxht` | `SalesContractService` |
| 购销合同 | `sales/cgjght` | `CgjghtService` |
| 销售合同 | `sales/xsht` | `XshtService` |
| 客户询价单 | `sales/xjd` | `XjdService` |
| 客户跟踪 | `sales/khgz` | `KhgzService` |
| 订单评审 | `sales/ddpsb` | `DdpsbService` |
| 单证管理 | `sales/dz` | `DzService` |
| 样品开发单 | `sales/ypkfd` | `YpkfdService` |

### 采购管理

| 模块 | 路由 | 服务 |
|---|---|---|
| 采购申请 | `purchase/cgsq` | `CgsqService` |
| 供应商报价 | `purchase/gysbj` | `GysbjService` |
| 面料采购合同 | `purchase/mldg` | `MldgService` |
| 辅料采购合同 | `purchase/flcg` | `FlcgService` |
| 成品加工合同 | `purchase/cpjg` | `CpjgService` |
| 付款申请 | `purchase/payreq` | `PayreqService` |

### 生产管理

| 模块 | 路由 | 服务 | 备注 |
|---|---|---|---|
| 生产传递单 | `production/ctd` | `CtdService` | |
| 完工单 | `production/wgd` | `WgdService` | |
| PMC计划 | `production/pmc` | `PmcService` | |
| 面料计划 | `production/mljh` | `MljhService` | |
| 辅料计划 | `production/fljh` | `FljhService` | |
| 外发加工单 | `production/wfjgd` | `WfjgdService` | |
| 生产任务 | `production/rw` | `RwService` | 只读视图 |
| 产量报工单 | `production/bgd` | `BgdService` | 含明细行 |
| 入库扫码记录 | `production/rksm` | `RksmService` | 只读 |
| 工序扫码待处理 | `production/smqd` | `SmqdService` | 只读 |

### 仓库管理

| 模块 | 路由 | 服务 |
|---|---|---|
| 原料入库单 | `inventory/rk` | `RkService` |
| 原料出库单 | `inventory/ck` | `CkService` |
| 库存余额 | `inventory/balance` | `BalanceService` |
| 库丰查询 | `inventory/kufeng` | `KufengService` |
| 成品入库单 | `inventory/cprkd` | `CprkdService` |
| 成品出库单 | `inventory/cpckd` | `CpckdService` |

### 财务管理

| 模块 | 路由 | 服务 | 备注 |
|---|---|---|---|
| 银行账 | `finance/bank` | `BankService` | |
| 银行对账单 | `finance/bankhzb` | `BankhzbService` | |
| 收款记录 | `finance/shoukuan` | `ShoukuanService` | |
| 结汇记录 | `finance/jh` | `JhService` | |
| 订单费用管理 | `finance/fpfy` | `FpfyService` | |
| 成本核算表 | `finance/cbhz` | `CbhzService` | 只读报表 |
| 应收账款(国外) | `finance/yszk` | `YszkService` | 只读报表 |
| 应付账款 | `finance/yfzk` | `YfzkService` | 只读报表 |
| 付款记录 | `finance/payrec` | `PayrecService` | |
| 开票记录 | `finance/kp` | `KpService` | |
| 发票记录 | `finance/fp` | `FpService` | |

### 物流发货

| 模块 | 路由 | 服务 |
|---|---|---|
| 发货申请单 | `shipping/fhsqd` | `FhsqdService` |
| 发货单 | `shipping/fhd` | `FhdService` |
| 发货计划 | `shipping/fhjh` | `FhjhService` |

### 质量管理

| 模块 | 路由 | 服务 |
|---|---|---|
| 半成品检验 | `quality/qc` | `QcService` |

### 亚马逊

| 模块 | 路由 | 服务 |
|---|---|---|
| 亚马逊订单 | `amazon/orders` | `AmzOrderService` |
| SKU主数据 | `amazon/sku` | `AmzSkuService` |
| 亚马逊发货 | `amazon/ship` | `AmzShipService` |

### 主数据

| 模块 | 路由 | 服务 |
|---|---|---|
| 客户档案 | `master/customers` | `CustomerService` |
| 产品档案 | `master/products` | — |
| 物料编码库 | `master/wlbm` | `WlbmService` |
| 产品花型库 | `master/hxk` | `HxkService` |
| 供应商管理 | `master/gys` | `GysService` |

### 系统管理

| 模块 | 路由 | 服务 |
|---|---|---|
| 用户与权限管理 | `admin/users` | `UserService` |
| 员工管理 | `admin/employees` | `EmployeeService` |
| 基础代码库 | `admin/fcode` | `FcodeService` |
| 公司抬头编辑 | `admin/gsth` | `GsthService` |

---

## 基础设施

### 后端（`ztex-api/`）
- ASP.NET Core 9 + EF Core + SQL Server（454 张表，Scaffold 自动生成）
- JWT 认证（兼容 Delphi MD5 + BCrypt 双模式）
- `SequenceService`：防并发单据号生成，格式 `PREFIX{YYYY}{NNN}`
- `ApprovalService`：签核流程
- `PermissionService`：菜单/按钮权限

### 前端（`ztex-web/`）
- React 18 + TypeScript + Vite
- Ant Design 5 + AG Grid Community
- Zustand（认证状态）
- `BillListPage`：通用列表组件（服务端分页、排序、搜索、日期筛选、列布局持久化）
- `ApprovalPanel`：签核组件
- `usePermission`：权限 Hook

### 新增模块标准流程

1. **后端 Service** — `ztex-api/Services/XxxService.cs`（record DTO + CRUD）
2. **后端 Controller** — `ztex-api/Controllers/XxxController.cs`（`[Route("api/xxx")]`）
3. **注册服务** — `Program.cs` 添加 `builder.Services.AddScoped<XxxService>()`
4. **前端 API** — `ztex-web/src/api/xxx.ts`
5. **前端页面** — `ztex-web/src/modules/[category]/XxxList.tsx` + `XxxEdit.tsx`
6. **路由** — `ztex-web/src/router/index.tsx` 添加 lazy import 和路由
7. **菜单** — `ztex-web/src/components/base/AppLayout.tsx` 添加菜单项
