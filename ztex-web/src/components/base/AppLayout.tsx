import { useState, useEffect } from 'react'
import { Outlet, useNavigate, useLocation } from 'react-router-dom'
import { Layout, Menu, Avatar, Dropdown, Typography } from 'antd'
import {
  DashboardOutlined,
  ShoppingOutlined,
  ShoppingCartOutlined,
  BarcodeOutlined,
  InboxOutlined,
  DollarOutlined,
  CarOutlined,
  AmazonOutlined,
  SettingOutlined,
  UserOutlined,
  LogoutOutlined,
  MenuFoldOutlined,
  MenuUnfoldOutlined,
  DatabaseOutlined,
  SafetyOutlined,
} from '@ant-design/icons'
import { useAuthStore } from '@/store/authStore'
import { authApi } from '@/api/auth'

const { Header, Sider, Content } = Layout

const menuItems = [
  { key: 'dashboard', label: '工作台', icon: <DashboardOutlined /> },
  {
    key: 'sales', label: '销售合同', icon: <ShoppingOutlined />,
    children: [
      { key: 'sales/ddh', label: '订单号申请' },
      { key: 'sales/wxht', label: '外销合同' },
      { key: 'sales/cgjght', label: '购销合同' },
      { key: 'sales/xsht', label: '销售合同' },
      { key: 'sales/xjd', label: '客户询价单' },
      { key: 'sales/khgz', label: '客户跟踪' },
      { key: 'sales/ddpsb', label: '订单评审' },
      { key: 'sales/dz', label: '单证管理' },
      { key: 'sales/ypkfd', label: '样品开发单' },
    ],
  },
  {
    key: 'purchase', label: '采购管理', icon: <ShoppingCartOutlined />,
    children: [
      { key: 'purchase/cgsq', label: '采购申请' },
      { key: 'purchase/gysbj', label: '供应商报价' },
      { key: 'purchase/mldg', label: '面料采购合同' },
      { key: 'purchase/flcg', label: '辅料采购合同' },
      { key: 'purchase/cpjg', label: '成品加工合同' },
      { key: 'purchase/payreq', label: '付款申请' },
    ],
  },
  {
    key: 'production', label: '生产管理', icon: <BarcodeOutlined />,
    children: [
      { key: 'production/ctd', label: '生产传递单' },
      { key: 'production/wgd', label: '完工单' },
      { key: 'production/pmc', label: 'PMC计划' },
      { key: 'production/mljh', label: '面料计划' },
      { key: 'production/fljh', label: '辅料计划' },
      { key: 'production/wfjgd', label: '外发加工单' },
      { key: 'production/rw', label: '生产任务' },
      { key: 'production/bgd', label: '产量报工单' },
      { key: 'production/rksm', label: '入库扫码记录' },
      { key: 'production/smqd', label: '工序扫码待处理' },
    ],
  },
  {
    key: 'inventory', label: '仓库管理', icon: <InboxOutlined />,
    children: [
      { key: 'inventory/rk', label: '入库单' },
      { key: 'inventory/ck', label: '出库单' },
      { key: 'inventory/balance', label: '库存余额' },
      { key: 'inventory/kufeng', label: '库丰查询' },
      { key: 'inventory/cprkd', label: '成品入库单' },
      { key: 'inventory/cpckd', label: '成品出库单' },
    ],
  },
  {
    key: 'finance', label: '财务管理', icon: <DollarOutlined />,
    children: [
      { key: 'finance/bank', label: '银行账' },
      { key: 'finance/bankhzb', label: '银行对账单' },
      { key: 'finance/shoukuan', label: '收款记录' },
      { key: 'finance/jh', label: '结汇记录' },
      { key: 'finance/fpfy', label: '订单费用管理' },
      { key: 'finance/cbhz', label: '成本核算表' },
      { key: 'finance/yszk', label: '应收账款(国外)' },
      { key: 'finance/yfzk', label: '应付账款' },
      { key: 'finance/payrec', label: '付款记录' },
      { key: 'finance/kp', label: '开票记录' },
      { key: 'finance/fp', label: '发票记录' },
    ],
  },
  {
    key: 'shipping', label: '物流发货', icon: <CarOutlined />,
    children: [
      { key: 'shipping/fhsqd', label: '发货申请单' },
      { key: 'shipping/fhd', label: '发货单' },
      { key: 'shipping/fhjh', label: '发货计划' },
    ],
  },
  {
    key: 'quality', label: '质量管理', icon: <SafetyOutlined />,
    children: [
      { key: 'quality/qc', label: '半成品检验' },
    ],
  },
  {
    key: 'amazon', label: '亚马逊', icon: <AmazonOutlined />,
    children: [
      { key: 'amazon/orders', label: '亚马逊订单' },
      { key: 'amazon/sku', label: 'SKU主数据' },
      { key: 'amazon/ship', label: '亚马逊发货' },
    ],
  },
  {
    key: 'master', label: '主数据', icon: <DatabaseOutlined />,
    children: [
      { key: 'master/customers', label: '客户档案' },
      { key: 'master/products', label: '产品档案' },
      { key: 'master/wlbm', label: '物料编码库' },
      { key: 'master/hxk', label: '产品花型库' },
      { key: 'master/gys', label: '供应商管理' },
    ],
  },
  {
    key: 'admin', label: '系统管理', icon: <SettingOutlined />,
    children: [
      { key: 'admin/users', label: '用户管理' },
      { key: 'admin/employees', label: '员工管理' },
      { key: 'admin/fcode', label: '基础代码库' },
      { key: 'admin/gsth', label: '公司抬头编辑' },
    ],
  },
]

// Only leaf items should trigger navigation
const leafKeys = new Set<string>(
  menuItems.flatMap(item =>
    'children' in item && item.children
      ? item.children.map(c => c.key as string)
      : [item.key as string]
  )
)

export default function AppLayout() {
  const [collapsed, setCollapsed] = useState(false)
  const [openKeys, setOpenKeys] = useState<string[]>([])
  const navigate = useNavigate()
  const location = useLocation()
  const user = useAuthStore((s) => s.user)
  const clearAuth = useAuthStore((s) => s.clearAuth)

  const currentKey = location.pathname.replace(/^\//, '')

  // Keep the active section expanded when route changes
  useEffect(() => {
    const group = currentKey.split('/')[0]
    if (group) setOpenKeys(prev => prev.includes(group) ? prev : [...prev, group])
  }, [currentKey])

  const handleLogout = async () => {
    await authApi.logout().catch(() => {})
    clearAuth()
    navigate('/login', { replace: true })
  }

  const userMenu = {
    items: [
      { key: 'profile', label: '个人信息', icon: <UserOutlined /> },
      { type: 'divider' as const },
      { key: 'logout', label: '退出登录', icon: <LogoutOutlined />, danger: true },
    ],
    onClick: ({ key }: { key: string }) => {
      if (key === 'logout') handleLogout()
    },
  }

  return (
    <Layout style={{ minHeight: '100vh' }}>
      <Sider
        trigger={null}
        collapsible
        collapsed={collapsed}
        width={220}
        theme="dark"
        style={{ boxShadow: '2px 0 8px rgba(0,0,0,0.15)' }}
      >
        {/* Logo 区域 */}
        <div style={{
          height: 56,
          display: 'flex',
          alignItems: 'center',
          justifyContent: collapsed ? 'center' : 'flex-start',
          padding: collapsed ? 0 : '0 20px',
          borderBottom: '1px solid rgba(255,255,255,0.08)',
          gap: 10,
          overflow: 'hidden',
        }}>
          <div style={{
            width: 28,
            height: 28,
            borderRadius: 8,
            background: 'linear-gradient(135deg, #4f46e5 0%, #7c3aed 100%)',
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            flexShrink: 0,
            fontSize: 14,
            fontWeight: 700,
            color: 'white',
          }}>
            Z
          </div>
          {!collapsed && (
            <Typography.Text strong style={{ fontSize: 15, color: 'white', letterSpacing: 1 }}>
              ZTEX ERP
            </Typography.Text>
          )}
        </div>

        <Menu
          mode="inline"
          theme="dark"
          selectedKeys={[currentKey]}
          openKeys={openKeys}
          onOpenChange={setOpenKeys}
          items={menuItems}
          style={{ borderRight: 0, height: 'calc(100vh - 57px)', overflowY: 'auto' }}
          onClick={({ key }) => { if (leafKeys.has(key)) navigate(`/${key}`) }}
        />
      </Sider>

      <Layout>
        <Header
          style={{
            padding: '0 24px',
            background: '#ffffff',
            borderBottom: '1px solid #f0f0f0',
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'space-between',
            height: 56,
            boxShadow: '0 1px 4px rgba(0,0,0,0.06)',
          }}
        >
          <div
            style={{ cursor: 'pointer', fontSize: 18, color: '#595959' }}
            onClick={() => setCollapsed(!collapsed)}
          >
            {collapsed ? <MenuUnfoldOutlined /> : <MenuFoldOutlined />}
          </div>

          <Dropdown menu={userMenu} placement="bottomRight">
            <div style={{ cursor: 'pointer', display: 'flex', alignItems: 'center', gap: 8 }}>
              <Avatar
                size={32}
                style={{
                  background: 'linear-gradient(135deg, #4f46e5 0%, #7c3aed 100%)',
                  fontSize: 13,
                  fontWeight: 600,
                }}
              >
                {user?.userName?.[0] ?? 'U'}
              </Avatar>
              <Typography.Text style={{ fontSize: 13, color: '#262626' }}>
                {user?.userName}
              </Typography.Text>
            </div>
          </Dropdown>
        </Header>

        <Content
          style={{
            margin: 24,
            background: '#ffffff',
            borderRadius: 12,
            height: 'calc(100vh - 104px)',
            boxSizing: 'border-box',
            overflow: 'hidden',
            boxShadow: '0 1px 6px rgba(0,0,0,0.06)',
            display: 'flex',
            flexDirection: 'column',
          }}
        >
          <div style={{ flex: 1, minHeight: 0, padding: 24, overflow: 'auto' }}>
            <Outlet />
          </div>
        </Content>
      </Layout>
    </Layout>
  )
}
