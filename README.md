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

| 工具 | 版本 | 下载 |
|---|---|---|
| Node.js | 18+ | https://nodejs.org |
| .NET SDK | 9.0 | https://dot.net/download |
| SQL Server | 2014+ | 使用现有服务器 |

## 快速启动

### 1. 配置数据库连接

编辑 `ztex-api/appsettings.json`，修改连接字符串：
```json
"DefaultConnection": "Server=YOUR_SERVER;Database=ZTEX;User Id=sa;Password=YOUR_PWD;TrustServerCertificate=True;"
```

### 2. 启动后端

```bash
cd ztex-api
dotnet run
# 后端运行在 http://localhost:5000
# Swagger: http://localhost:5000/swagger
```

### 3. 启动前端

```bash
cd ztex-web
npm install
npm run dev
# 前端运行在 http://localhost:5173
```

### 4. 运行单元测试

```bash
# 避免与运行中的 Debug 版 API 争抢文件锁，使用 Release 模式
dotnet test ztex-api.Tests/ztex-api.Tests.csproj -c Release
```

---

## 迁移进度

### ✅ 已完成模块（前后端均已实现）

#### 销售管理
| 模块 | 路由 | 服务 |
|---|---|---|
| 外销合同 | `sales/wxht` | `SalesContractService` |
| 购销合同 | `sales/cgjght` | `CgjghtService` |
| 销售合同 | `sales/xsht` | `XshtService` |
| 客户询价单 | `sales/xjd` | `XjdService` |
| 客户跟踪 | `sales/khgz` | `KhgzService` |
| 订单评审 | `sales/ddpsb` | `DdpsbService` |

#### 采购管理
| 模块 | 路由 | 服务 |
|---|---|---|
| 采购申请 | `purchase/cgsq` | `CgsqService` |
| 供应商报价 | `purchase/gysbj` | `GysbjService` |
| 付款申请 | `purchase/payreq` | `PayreqService` |

#### 生产管理
| 模块 | 路由 | 服务 |
|---|---|---|
| 生产传递单 | `production/ctd` | `CtdService` |
| 完工单 | `production/wgd` | `WgdService` |
| PMC计划（列表） | `production/pmc` | `PmcService` |
| 外发加工单 | `production/wfjgd` | `WfjgdService` |

#### 仓库管理
| 模块 | 路由 | 服务 |
|---|---|---|
| 原料入库单 | `inventory/rk` | `RkService` |
| 原料出库单 | `inventory/ck` | `CkService` |
| 库存余额 | `inventory/balance` | `BalanceService` |
| 成品入库单 | `inventory/cprkd` | `CprkdService` |
| 成品出库单 | `inventory/cpckd` | `CpckdService` |

#### 财务管理
| 模块 | 路由 | 服务 |
|---|---|---|
| 银行账 | `finance/bank` | `BankService` |
| 银行对账单 | `finance/bankhzb` | `BankhzbService` |
| 收款记录 | `finance/shoukuan` | `ShoukuanService` |
| 付款记录 | `finance/payrec` | `PayrecService` |
| 开票记录 | `finance/kp` | `KpService` |
| 发票记录 | `finance/fp` | `FpService` |

#### 物流发货
| 模块 | 路由 | 服务 |
|---|---|---|
| 发货申请单 | `shipping/fhsqd` | `FhsqdService` |
| 发货单 | `shipping/fhd` | `FhdService` |
| 发货计划 | `shipping/fhjh` | `FhjhService` |

#### 质量管理
| 模块 | 路由 | 服务 |
|---|---|---|
| 半成品检验 | `quality/qc` | `QcService` |

#### 亚马逊
| 模块 | 路由 | 服务 |
|---|---|---|
| 亚马逊订单 | `amazon/orders` | `AmzOrderService` |
| SKU主数据 | `amazon/sku` | `AmzSkuService` |
| 亚马逊发货 | `amazon/ship` | `AmzShipService` |

#### 系统管理 / 主数据
| 模块 | 路由 | 服务 |
|---|---|---|
| 用户管理 | `admin/users` | `UserService` |
| 员工管理 | `admin/employees` | `EmployeeService` |
| 客户档案 | `master/customers` | `CustomerService` |
| 产品档案 | `master/products` | — |

---

### ⚠️ 部分完成

| 模块 | 问题 |
|---|---|
| PMC计划 | 有列表页，缺新建/编辑表单（`PmcEdit`）|
| 审批流程 | `ApprovalService` 和 `ApprovalPanel` 组件已实现，嵌入各单据表单；但无独立待审批列表页 |

---

### ❌ 未迁移

| 模块 | 后端 | 说明 |
|---|---|---|
| 部门管理 | `DeptController` (`/api/depts`) | 后端接口已有，前端无页面 |

---

## 基础设施

### 后端（`ztex-api/`）
- ASP.NET Core + EF Core + SQL Server
- JWT 认证（兼容 Delphi MD5 + BCrypt）
- `SequenceService`：防并发单据号生成
- `ApprovalService`：签核流程
- `PermissionService`：菜单/按钮权限判断
- 287 个单元测试，全部通过（`ztex-api.Tests/`）

### 前端（`ztex-web/`）
- React 18 + TypeScript + Vite
- Ant Design 5 + AG Grid
- Zustand（JWT store）
- `BillListPage`：通用列表组件（替代 Delphi TFrmBaseMng）
- `ApprovalPanel`：签核组件（替代 TFrameSignRS）
- `usePermission`：权限 Hook（对应 Values.HasRight）
