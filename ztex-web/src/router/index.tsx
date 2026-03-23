import { createBrowserRouter, Navigate } from 'react-router-dom'
import { lazy, Suspense } from 'react'
import { Spin } from 'antd'
import AppLayout from '@/components/base/AppLayout'
import RequireAuth from '@/components/base/RequireAuth'

const LoginPage = lazy(() => import('@/modules/admin/LoginPage'))
const Dashboard = lazy(() => import('@/modules/admin/Dashboard'))

// 销售模块
const WxhtList = lazy(() => import('@/modules/sales/WxhtList'))
const CgjghtList = lazy(() => import('@/modules/sales/CgjghtList'))
const XshtList = lazy(() => import('@/modules/sales/XshtList'))
const XjdList = lazy(() => import('@/modules/sales/XjdList'))

// 采购模块
const CgsqList = lazy(() => import('@/modules/purchase/CgsqList'))
const GysbjList = lazy(() => import('@/modules/purchase/GysbjList'))
const PayreqList = lazy(() => import('@/modules/purchase/PayreqList'))

// 库存模块
const RkList = lazy(() => import('@/modules/inventory/RkList'))
const CkList = lazy(() => import('@/modules/inventory/CkList'))
const BalanceList = lazy(() => import('@/modules/inventory/BalanceList'))

// 生产模块
const CtdList = lazy(() => import('@/modules/production/CtdList'))
const WgdList = lazy(() => import('@/modules/production/WgdList'))
const PmcList = lazy(() => import('@/modules/production/PmcList'))

// 财务模块
const BankList = lazy(() => import('@/modules/finance/BankList'))
const PayrecList = lazy(() => import('@/modules/finance/PayrecList'))
const KpList = lazy(() => import('@/modules/finance/KpList'))
const FpList = lazy(() => import('@/modules/finance/FpList'))

// 物流模块
const FhdList = lazy(() => import('@/modules/shipping/FhdList'))

// 质检模块
const QcList = lazy(() => import('@/modules/quality/QcList'))

// 亚马逊模块
const AmzOrderList = lazy(() => import('@/modules/amazon/AmzOrderList'))
const AmzSkuList = lazy(() => import('@/modules/amazon/AmzSkuList'))
const AmzShipList = lazy(() => import('@/modules/amazon/AmzShipList'))

// 财务模块（新增）
const ShoukuanList = lazy(() => import('@/modules/finance/ShoukuanList'))
const BankhzbList = lazy(() => import('@/modules/finance/BankhzbList'))

// 物流模块（新增）
const FhsqdList = lazy(() => import('@/modules/shipping/FhsqdList'))
const FhjhList = lazy(() => import('@/modules/shipping/FhjhList'))

// 销售模块（新增）
const KhgzList = lazy(() => import('@/modules/sales/KhgzList'))
const DdpsbList = lazy(() => import('@/modules/sales/DdpsbList'))

// 仓库模块（新增）
const CpckdList = lazy(() => import('@/modules/inventory/CpckdList'))
const CprkdList = lazy(() => import('@/modules/inventory/CprkdList'))

// 生产模块（新增）
const WfjgdList = lazy(() => import('@/modules/production/WfjgdList'))

// 系统管理
const UserManagement = lazy(() => import('@/modules/admin/UserManagement'))
const EmployeeList = lazy(() => import('@/modules/admin/EmployeeList'))

// 主数据
const CustomerManagement = lazy(() => import('@/modules/admin/CustomerManagement'))
const ProductList = lazy(() => import('@/modules/admin/ProductList'))

const Loading = () => (
  <div style={{ display: 'flex', justifyContent: 'center', padding: '100px' }}>
    <Spin size="large" />
  </div>
)

const wrap = (element: React.ReactNode) => (
  <Suspense fallback={<Loading />}>{element}</Suspense>
)

export const router = createBrowserRouter([
  {
    path: '/login',
    element: wrap(<LoginPage />),
  },
  {
    path: '/',
    element: (
      <RequireAuth>
        <AppLayout />
      </RequireAuth>
    ),
    children: [
      { index: true, element: <Navigate to="/dashboard" replace /> },
      { path: 'dashboard', element: wrap(<Dashboard />) },
      // 销售模块
      { path: 'sales/wxht', element: wrap(<WxhtList />) },
      { path: 'sales/cgjght', element: wrap(<CgjghtList />) },
      { path: 'sales/xsht', element: wrap(<XshtList />) },
      { path: 'sales/xjd', element: wrap(<XjdList />) },
      // 采购模块
      { path: 'purchase/cgsq', element: wrap(<CgsqList />) },
      { path: 'purchase/gysbj', element: wrap(<GysbjList />) },
      { path: 'purchase/payreq', element: wrap(<PayreqList />) },
      // 库存模块
      { path: 'inventory/rk', element: wrap(<RkList />) },
      { path: 'inventory/ck', element: wrap(<CkList />) },
      { path: 'inventory/balance', element: wrap(<BalanceList />) },
      // 生产模块
      { path: 'production/ctd', element: wrap(<CtdList />) },
      { path: 'production/wgd', element: wrap(<WgdList />) },
      { path: 'production/pmc', element: wrap(<PmcList />) },
      // 财务模块
      { path: 'finance/bank', element: wrap(<BankList />) },
      { path: 'finance/payrec', element: wrap(<PayrecList />) },
      { path: 'finance/kp', element: wrap(<KpList />) },
      { path: 'finance/fp', element: wrap(<FpList />) },
      // 物流模块
      { path: 'shipping/fhd', element: wrap(<FhdList />) },
      // 质检模块
      { path: 'quality/qc', element: wrap(<QcList />) },
      // 亚马逊模块
      { path: 'amazon/orders', element: wrap(<AmzOrderList />) },
      { path: 'amazon/sku', element: wrap(<AmzSkuList />) },
      { path: 'amazon/ship', element: wrap(<AmzShipList />) },
      // 销售模块（新增）
      { path: 'sales/khgz', element: wrap(<KhgzList />) },
      { path: 'sales/ddpsb', element: wrap(<DdpsbList />) },
      // 财务模块（新增）
      { path: 'finance/shoukuan', element: wrap(<ShoukuanList />) },
      { path: 'finance/bankhzb', element: wrap(<BankhzbList />) },
      // 物流模块（新增）
      { path: 'shipping/fhsqd', element: wrap(<FhsqdList />) },
      { path: 'shipping/fhjh', element: wrap(<FhjhList />) },
      // 仓库模块（新增）
      { path: 'inventory/cpckd', element: wrap(<CpckdList />) },
      { path: 'inventory/cprkd', element: wrap(<CprkdList />) },
      // 生产模块（新增）
      { path: 'production/wfjgd', element: wrap(<WfjgdList />) },
      // 系统管理
      { path: 'admin/users', element: wrap(<UserManagement />) },
      { path: 'admin/employees', element: wrap(<EmployeeList />) },
      // 主数据
      { path: 'master/customers', element: wrap(<CustomerManagement />) },
      { path: 'master/products', element: wrap(<ProductList />) },
    ],
  },
  {
    path: '*',
    element: <Navigate to="/" replace />,
  },
])
