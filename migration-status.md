# ZTEX ERP 迁移状态报告

> 生成日期：2026-03-22
> Delphi 源文件总数：510 个 .pas 文件
> Web 已实现路由：25 个页面模块

---

## 一、已迁移功能（Web 已实现）

### 销售模块
| Delphi 源文件 | Web 路由 | 组件文件 | 状态 |
|---|---|---|---|
| WxhtMng.pas | `/sales/wxht` | WxhtList + WxhtEdit | ✅ 完成 |
| CGJGHT_Mng.pas | `/sales/cgjght` | CgjghtList + CgjghtEdit | ✅ 完成 |
| XSHTMng.pas | `/sales/xsht` | XshtList + XshtEdit | ✅ 完成 |
| KhXJDMng.pas / XJZ_Mng.pas | `/sales/xjd` | XjdList + XjdEdit | ✅ 完成 |

### 采购模块
| Delphi 源文件 | Web 路由 | 组件文件 | 状态 |
|---|---|---|---|
| CGSQMng.pas | `/purchase/cgsq` | CgsqList + CgsqEdit | ✅ 完成 |
| GysBjbMng.pas | `/purchase/gysbj` | GysbjList + GysbjEdit | ✅ 完成 |
| PayRequestMng.pas | `/purchase/payreq` | PayreqList + PayreqEdit | ✅ 完成 |

### 库存模块
| Delphi 源文件 | Web 路由 | 组件文件 | 状态 |
|---|---|---|---|
| Rkd_Mng.pas | `/inventory/rk` | RkList + RkEdit | ✅ 完成 |
| Ckd_Mng.pas | `/inventory/ck` | CkList + CkEdit | ✅ 完成 |
| （库存余额汇总） | `/inventory/balance` | BalanceList | ✅ 完成（仅列表） |

### 生产模块
| Delphi 源文件 | Web 路由 | 组件文件 | 状态 |
|---|---|---|---|
| CTDtoExcel_Mng.pas | `/production/ctd` | CtdList + CtdEdit | ✅ 基础完成 |
| WGD_Mng.pas | `/production/wgd` | WgdList + WgdEdit | ✅ 基础完成 |
| PMC_BaseJH.pas | `/production/pmc` | PmcList | ✅ 完成（仅列表） |

### 财务模块
| Delphi 源文件 | Web 路由 | 组件文件 | 状态 |
|---|---|---|---|
| BankAcc_Mng.pas | `/finance/bank` | BankList + BankEdit | ✅ 完成 |
| SKRec_Mng.pas | `/finance/payrec` | PayrecList + PayrecEdit | ✅ 完成 |
| FPKPMng.pas | `/finance/kp` | KpList + KpEdit | ✅ 完成 |
| FPOutMng.pas | `/finance/fp` | FpList + FpEdit | ✅ 完成 |

### 物流模块
| Delphi 源文件 | Web 路由 | 组件文件 | 状态 |
|---|---|---|---|
| FhdMng.pas | `/shipping/fhd` | FhdList + FhdEdit | ✅ 完成 |

### 质检模块
| Delphi 源文件 | Web 路由 | 组件文件 | 状态 |
|---|---|---|---|
| QCYEB_Mng.pas | `/quality/qc` | QcList + QcEdit | ✅ 完成 |

### 亚马逊模块
| Delphi 源文件 | Web 路由 | 组件文件 | 状态 |
|---|---|---|---|
| AmzOrder_Mng.pas | `/amazon/orders` | AmzOrderList + AmzOrderEdit | ✅ 完成 |
| AmzLoadSku.pas | `/amazon/sku` | AmzSkuList + AmzSkuEdit | ✅ 完成 |
| AmzLoadShip.pas | `/amazon/ship` | AmzShipList + AmzShipEdit | ✅ 完成 |

### 系统与主数据
| Delphi 源文件 | Web 路由 | 组件文件 | 状态 |
|---|---|---|---|
| UserMng.pas | `/admin/users` | UserManagement | ✅ 完成 |
| EditClient / EditFClient | `/master/customers` | CustomerManagement | ✅ 完成 |
| Product_New.pas | `/master/products` | ProductList | ✅ 完成 |
| （主界面仪表板） | `/dashboard` | Dashboard | ✅ 完成 |

---

## 二、未迁移功能（Delphi 有，Web 没有）

### 2.1 采购 / 供应商
| Delphi 源文件 | 功能说明 | 优先级建议 |
|---|---|---|
| BDRequestMng.pas + BDRequestEdt.pas | 供应商询价申请单 | 中 |
| GYSinquireMng.pas + GYSinquireEdt.pas | 供应商询价管理 | 中 |
| MYCGBJMng.pas + MYCGBJEdt.pas | 毛样采购报价 | 低 |
| CJKLD_Edt.pas + CJKLDMng.pas | 采购类联单 | 低 |
| BLsqdMng.pas + BLsqdEdt.pas | 补料申请单 | 中 |

### 2.2 仓库 / 库存
| Delphi 源文件 | 功能说明 | 优先级建议 |
|---|---|---|
| CPCkdMng.pas + CPCkdEdt.pas | 车间出库单 | 高 |
| CPRkdMng.pas + CPRkdEdt.pas | 车间入库单 | 高 |
| BCPCkdMng.pas + BCPCkdEdt.pas | BCP 出库单 | 中 |
| BCPRkdMng.pas + BCPRkdEdt.pas | BCP 入库单 | 中 |
| BCPJYMng.pas + BCPJYEdt.pas | BCP 加工 | 低 |
| RCKD_Qry_Edt.pas | 入出库查询（高级） | 中 |
| KcKw_Adj.pas | 库存库位调整 | 中 |

### 2.3 生产 / 计划
| Delphi 源文件 | 功能说明 | 优先级建议 |
|---|---|---|
| CTD_AdjustEdt.pas | 生产传递单调整 | 高 |
| CTD_Progress.pas | 生产传递单进度追踪 | 高 |
| WGD_Qry_Edt.pas | 完工单查询（高级） | 中 |
| WGD_Query.pas / WGD_Total.pas | 完工单汇总报表 | 中 |
| WeekPlanMng.pas | 周生产计划 | 中 |
| PMC_WeekSCJH.pas / PMC_MonSCJH.pas | PMC 周/月生产计划 | 中 |
| MLJH_Mng.pas + MLJH_Edt.pas | 物料计划 | 中 |
| FLJH_Mng.pas + FLJH_Edt.pas | 分类计划 | 低 |
| Fac_wkplanEdt.pas | 工厂工作计划 | 低 |
| DDScCTD_Mng.pas + DDScCTDEdt.pas | 订单扫码关联 CTD | 中 |
| GZD_Mng.pas + GZD_Edt.pas | 工作单 | 中 |
| GZDXZ_Mng.pas + GZDXZ_Edt.pas | 工作单选择 | 低 |
| WfJgd_Mng.pas + WfJgd_Edt.pas | 外发加工单 | 中 |

### 2.4 销售 / 订单
| Delphi 源文件 | 功能说明 | 优先级建议 |
|---|---|---|
| DDHMng.pas | 订单汇总 | 高 |
| DDHPlanMng.pas | 订单计划 | 高 |
| DDHscMng.pas + DDHscEdt.pas | 订单审查 | 高 |
| DDreviewMng.pas + DDReviewEdt.pas | 订单评审 | 高 |
| DDGjBMng.pas + DDGJBEdt.pas | 订单跟进表 | 中 |
| QTHT_Mng.pas | 其他合同 | 低 |
| DFDDMng.pas | 代发订单 | 低 |
| DFSQMng.pas + DFSQEdt.pas | 代发申请 | 低 |
| CGJGHTWt_Edt.pas | 外贸购销合同（加权版） | 中 |
| HtZFMng.pas | 合同支付记录 | 中 |
| DHTZMng.pas | 合同通知 | 低 |

### 2.5 物流 / 发货
| Delphi 源文件 | 功能说明 | 优先级建议 |
|---|---|---|
| FhSqdMng.pas + FhSqd_Edt.pas | 发货申请单 | 高 |
| TFHD_Mng.pas | T 发货单 | 中 |
| FHJHMng.pas + FHJH_Edt.pas | 发货计划 | 中 |
| FHD_IMPort.pas | 发货单导入（Excel） | 低 |

### 2.6 财务
| Delphi 源文件 | 功能说明 | 优先级建议 |
|---|---|---|
| BankHzb_Mng.pas | 银行汇总 | 高 |
| BankHzbMore_Mng.pas | 银行汇总详情 | 中 |
| CashAcc_Mng.pas | 现金账 | 中 |
| InMoney_Mng.pas | 收款记录 | 高 |
| HxdMng.pas + YHZ_Mng.pas | 汇兑单 / 银行结转 | 中 |
| Kptz_Mng.pas | 开票汇总报表 | 中 |
| SJFY_Mng.pas | 数据分析财务 | 低 |
| QtYFRecMng.pas + QtYfRecEdt.pas | 其他运费记录 | 低 |
| BillYF_Mng.pas + BillYF_Edt.pas | 账单运费 | 低 |
| YHBG_Mng.pas | 银行报告 | 低 |
| FKRec_Mng.pas | 付款记录（外部） | 低 |
| NxYsk_YE_Mng.pas | 内销预收款余额 | 低 |

### 2.7 质检
| Delphi 源文件 | 功能说明 | 优先级建议 |
|---|---|---|
| JChdMng.pas / Jcd_Mng.pas | 检查单 | 中 |
| QCYE_Init.pas | QC 初始化 | 低 |

### 2.8 客户跟踪 / 统计
| Delphi 源文件 | 功能说明 | 优先级建议 |
|---|---|---|
| ClientTrackMng.pas + ClientTrackEdt.pas | 客户跟踪记录 | 高 |
| KHTrackMng.pas + KHTrackEdt.pas | 客户行动跟踪 | 高 |
| ClTjbMng.pas | 客户统计表 | 中 |

### 2.9 主数据补充
| Delphi 源文件 | 功能说明 | 优先级建议 |
|---|---|---|
| Emplo_Mng.pas + Emplo_Edt.pas | 员工管理 | 中 |
| Material_Library.pas / Material_ML_Edt.pas | 物料库 | 中 |
| Product_HXPIC_Edt.pas | 产品图片管理 | 低 |
| Product_Net_Edt.pas + Product_net.pas | 产品网络 / 组合 | 低 |
| YPKfdMng.pas + YPKfd_Edt.pas | 产品库发单 | 低 |

### 2.10 亚马逊
| Delphi 源文件 | 功能说明 | 优先级建议 |
|---|---|---|
| AmzOrderTrack.pas | 亚马逊订单追踪 | 中 |
| AmzOrderToShip.pas | 亚马逊待发货列表 | 中 |
| Import_AmzOrder.pas | 亚马逊订单导入 | 低 |
| Y1688DfmxMng.pas | 1688 订单明细 | 低 |

### 2.11 系统 / 审批 / 工具
| Delphi 源文件 | 功能说明 | 优先级建议 |
|---|---|---|
| SignTask_Mng.pas | 签名任务列表（审批中心） | 高 |
| Dzdd_Mng.pas + Dzdd_Edt.pas | 电子单据管理 | 中 |
| SampleMng.pas | 样品管理 | 中 |
| SetSys.pas | 系统设置 | 中 |
| CompanyInfoSetup.pas | 公司信息设置 | 低 |
| SetClientRight.pas | 客户权限设置 | 低 |
| CodeRules.pas | 单据编号规则配置 | 低 |
| XTgs_Mng.pas | 系统公式 | 低 |

---

## 三、功能改动说明（行为有变化）

### 3.1 认证与安全
| 方面 | Delphi 原版 | Web 版 | 说明 |
|---|---|---|---|
| 登录方式 | 桌面窗口 + UKey/IKey 硬件锁 | JWT Token + 浏览器 | 去掉了硬件锁，依赖 Token 过期机制 |
| 密码存储 | MD5 直接比较 | 兼容 MD5（向后兼容） | AuthService 保留了 MD5 比较逻辑 |
| Token 刷新 | N/A（桌面会话） | axios 拦截器自动续签 | 无感刷新，过期重新登录 |

### 3.2 权限系统
| 方面 | Delphi 原版 | Web 版 | 说明 |
|---|---|---|---|
| 权限检查 | Values.pas 硬编码函数 | PermissionService + usePermission hook | 从基于角色代码改为 JWT claims |
| 客户数据过滤 | Base_Frm.AllowAccessBill() | CustomerScopeMiddleware | 从前端逻辑移至后端中间件 |
| 菜单可见性 | 运行时判断隐藏/显示菜单项 | 路由守卫 + RequireAuth | 相同效果，实现方式不同 |

### 3.3 审批工作流
| 方面 | Delphi 原版 | Web 版 | 说明 |
|---|---|---|---|
| 审批界面 | 每个 Form 内嵌 TFrameSignRS | 统一 ApprovalPanel 组件 | Web 版更一致，减少重复代码 |
| 审批记录 | 存在各单据表的签名字段 | 独立 ApprovalRecord 表 | 结构更清晰，但需确认数据映射 |
| 审批任务入口 | SignTask_Mng（独立审批任务列表） | **尚未实现** | 待开发，目前只能在单据内审批 |

### 3.4 界面与交互
| 方面 | Delphi 原版 | Web 版 | 说明 |
|---|---|---|---|
| 界面框架 | MDI 多文档界面（多窗口并行） | SPA 单页应用（路由切换） | 不能同时开多个窗口 |
| 数据表格 | TDBGrid（Delphi 原生） | AG Grid（企业级 Web 表格） | 功能对等，支持排序/筛选 |
| 表单组件 | Delphi VCL 控件 | Ant Design 5 | 视觉风格不同，功能对等 |
| 弹出编辑 | 独立 Form 窗口 | Modal 对话框 | 如 WxhtEdit 是 Modal |

### 3.5 打印与报表
| 方面 | Delphi 原版 | Web 版 | 说明 |
|---|---|---|---|
| 打印 | FastReport / QuickReport 集成 | **尚未实现** | 高优先级待开发 |
| Excel 导出 | 直接操作 Excel COM 对象 | **尚未实现** | AG Grid 有内置导出，待接入 |
| Excel 导入 | ImportXls.pas | **尚未实现** | 多个模块依赖 Excel 批量导入 |

### 3.6 数据访问
| 方面 | Delphi 原版 | Web 版 | 说明 |
|---|---|---|---|
| 数据访问 | BDE/ADO 直连 SQL Server | REST API + EF Core | 增加了网络层，性能有所变化 |
| 实体模型 | Delphi 数据集（TDataSet） | 454 个 EF Core 实体（自动生成） | 数据库结构未变，字段名保持中文 |
| 序列号生成 | Sv_Data.pas 函数 | SequenceService（并发安全） | Web 版修复了并发竞态问题 |

### 3.7 硬件集成（已去除）
| Delphi 功能 | 状态 | 说明 |
|---|---|---|
| 条码扫描 (BarcodeScanner.pas, ScanMain.pas) | ❌ 未实现 | 需要浏览器摄像头/串口 API |
| UKey / IKey 硬件狗 | ❌ 移除 | Web 环境无法访问 USB 设备 |

---

## 四、迁移完成度统计

| 模块 | Delphi 主要表单数 | Web 已完成 | 完成度 |
|---|---|---|---|
| 销售合同 | ~8 个 | 4 个 | ~50% |
| 采购管理 | ~8 个 | 3 个 | ~38% |
| 库存管理 | ~7 个 | 3 个 | ~43% |
| 生产管理 | ~10 个 | 3 个 | ~30% |
| 财务管理 | ~12 个 | 4 个 | ~33% |
| 物流发货 | ~5 个 | 1 个 | ~20% |
| 质检管理 | ~3 个 | 1 个 | ~33% |
| 亚马逊 | ~5 个 | 3 个 | ~60% |
| 主数据/系统 | ~15 个 | 3 个 | ~20% |
| **合计** | **~73 个主要表单** | **~25 个** | **~34%** |

---

## 五、建议下一步优先开发

按业务重要性排序：

1. **发货申请单** (FhSqd) — 发货流程前置环节
2. **收款记录** (InMoney) — 财务核心
3. **订单审查/评审** (DDHsc, DDreview) — 销售流程关键节点
4. **车间出入库** (CPCkd, CPRkd) — 生产现场必用
5. **审批任务中心** (SignTask) — 当前审批只能在单据内操作，缺少统一入口
6. **客户跟踪** (ClientTrack, KHTrack) — 销售 CRM 功能
7. **CTD 进度/调整** (CTD_Adjust, CTD_Progress) — 生产跟踪完整性
8. **银行汇总** (BankHzb) — 财务对账
9. **Excel 导出/打印** — 所有模块通用，影响实际使用
10. **员工管理** (Emplo) — 系统基础数据

---

*本文档由代码对比分析自动生成，如有遗漏请手动补充。*
