import { createBrowserRouter, Navigate } from 'react-router-dom'
import { lazy, Suspense } from 'react'
import { Spin } from 'antd'
import AppLayout from '@/components/base/AppLayout'
import RequireAuth from '@/components/base/RequireAuth'

const LoginPage = lazy(() => import('@/modules/admin/LoginPage'))
const Dashboard = lazy(() => import('@/modules/admin/Dashboard'))

// 销售模块
const DdhList = lazy(() => import('@/modules/sales/DdhList'))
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
const MljhList = lazy(() => import('@/modules/production/MljhList'))
const FljhList = lazy(() => import('@/modules/production/FljhList'))
const MldgList = lazy(() => import('@/modules/purchase/MldgList'))
const FlcgList = lazy(() => import('@/modules/purchase/FlcgList'))
const CpjgList = lazy(() => import('@/modules/purchase/CpjgList'))
const KufengList = lazy(() => import('@/modules/inventory/KufengList'))
const DzList = lazy(() => import('@/modules/sales/DzList'))
const YpkfdList = lazy(() => import('@/modules/sales/YpkfdList'))
const JhList = lazy(() => import('@/modules/finance/JhList'))
const FpfyList = lazy(() => import('@/modules/finance/FpfyList'))
const CbhzList = lazy(() => import('@/modules/finance/CbhzList'))
const YszkList = lazy(() => import('@/modules/finance/YszkList'))
const YfzkList = lazy(() => import('@/modules/finance/YfzkList'))
const WlbmList = lazy(() => import('@/modules/system/WlbmList'))
const HxkList = lazy(() => import('@/modules/system/HxkList'))
const GysList = lazy(() => import('@/modules/system/GysList'))
const FcodePage = lazy(() => import('@/modules/system/FcodePage'))
const GsthPage = lazy(() => import('@/modules/system/GsthPage'))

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
const RwList = lazy(() => import('@/modules/production/RwList'))
const BgdList = lazy(() => import('@/modules/production/BgdList'))
const RksmList = lazy(() => import('@/modules/production/RksmList'))
const SmqdList = lazy(() => import('@/modules/production/SmqdList'))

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
      { path: 'sales/ddh', element: wrap(<DdhList />) },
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
      { path: 'inventory/kufeng', element: wrap(<KufengList />) },
      // 生产模块
      { path: 'production/ctd', element: wrap(<CtdList />) },
      { path: 'production/wgd', element: wrap(<WgdList />) },
      { path: 'production/pmc', element: wrap(<PmcList />) },
      { path: 'production/mljh', element: wrap(<MljhList />) },
      { path: 'production/fljh', element: wrap(<FljhList />) },
      { path: 'purchase/mldg', element: wrap(<MldgList />) },
      { path: 'purchase/flcg', element: wrap(<FlcgList />) },
      { path: 'purchase/cpjg', element: wrap(<CpjgList />) },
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
      { path: 'sales/dz', element: wrap(<DzList />) },
      { path: 'sales/ypkfd', element: wrap(<YpkfdList />) },
      { path: 'finance/jh', element: wrap(<JhList />) },
      { path: 'finance/fpfy', element: wrap(<FpfyList />) },
      { path: 'finance/cbhz', element: wrap(<CbhzList />) },
      { path: 'finance/yszk', element: wrap(<YszkList />) },
      { path: 'finance/yfzk', element: wrap(<YfzkList />) },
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
      { path: 'production/rw', element: wrap(<RwList />) },
      { path: 'production/bgd', element: wrap(<BgdList />) },
      { path: 'production/rksm', element: wrap(<RksmList />) },
      { path: 'production/smqd', element: wrap(<SmqdList />) },
      // 系统管理
      { path: 'admin/users', element: wrap(<UserManagement />) },
      { path: 'admin/employees', element: wrap(<EmployeeList />) },
      // 主数据
      { path: 'master/customers', element: wrap(<CustomerManagement />) },
      { path: 'master/products', element: wrap(<ProductList />) },
      { path: 'master/wlbm', element: wrap(<WlbmList />) },
      { path: 'master/hxk', element: wrap(<HxkList />) },
      { path: 'master/gys', element: wrap(<GysList />) },
      { path: 'admin/fcode', element: wrap(<FcodePage />) },
      { path: 'admin/gsth', element: wrap(<GsthPage />) },
    ],
  },
  {
    path: '*',
    element: <Navigate to="/" replace />,
  },
])
