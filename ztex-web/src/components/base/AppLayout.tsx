import { useState } from 'react'
import { Outlet, useNavigate, useLocation } from 'react-router-dom'
import { Layout, Menu, Avatar, Dropdown, Typography, theme } from 'antd'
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
      { key: 'sales/wxht', label: '外销合同' },
      { key: 'sales/cgjght', label: '购销合同' },
      { key: 'sales/xsht', label: '销售合同' },
      { key: 'sales/xjd', label: '客户询价单' },
    ],
  },
  {
    key: 'purchase', label: '采购管理', icon: <ShoppingCartOutlined />,
    children: [
      { key: 'purchase/cgsq', label: '采购申请' },
      { key: 'purchase/gysbj', label: '供应商报价' },
      { key: 'purchase/payreq', label: '付款申请' },
    ],
  },
  {
    key: 'production', label: '生产管理', icon: <BarcodeOutlined />,
    children: [
      { key: 'production/ctd', label: '生产传递单' },
      { key: 'production/wgd', label: '完工单' },
      { key: 'production/pmc', label: 'PMC计划' },
    ],
  },
  {
    key: 'inventory', label: '仓库管理', icon: <InboxOutlined />,
    children: [
      { key: 'inventory/rk', label: '入库单' },
      { key: 'inventory/ck', label: '出库单' },
      { key: 'inventory/balance', label: '库存余额' },
    ],
  },
  {
    key: 'finance', label: '财务管理', icon: <DollarOutlined />,
    children: [
      { key: 'finance/bank', label: '银行账' },
      { key: 'finance/payrec', label: '付款记录' },
      { key: 'finance/kp', label: '开票记录' },
      { key: 'finance/fp', label: '发票记录' },
    ],
  },
  {
    key: 'shipping', label: '物流发货', icon: <CarOutlined />,
    children: [
      { key: 'shipping/fhd', label: '发货单' },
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
    ],
  },
  {
    key: 'admin', label: '系统管理', icon: <SettingOutlined />,
    children: [
      { key: 'admin/users', label: '用户管理' },
    ],
  },
]

export default function AppLayout() {
  const [collapsed, setCollapsed] = useState(false)
  const navigate = useNavigate()
  const location = useLocation()
  const { token } = theme.useToken()
  const user = useAuthStore((s) => s.user)
  const clearAuth = useAuthStore((s) => s.clearAuth)

  const currentKey = location.pathname.replace('/', '')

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
        style={{ background: token.colorBgContainer, borderRight: `1px solid ${token.colorBorderSecondary}` }}
      >
        <div style={{ height: 48, display: 'flex', alignItems: 'center', justifyContent: 'center', borderBottom: `1px solid ${token.colorBorderSecondary}` }}>
          {!collapsed && (
            <Typography.Text strong style={{ fontSize: 16, color: token.colorPrimary }}>
              ZTEX ERP
            </Typography.Text>
          )}
        </div>
        <Menu
          mode="inline"
          selectedKeys={[currentKey]}
          defaultOpenKeys={[currentKey.split('/')[0]]}
          items={menuItems}
          style={{ borderRight: 0, height: 'calc(100vh - 49px)', overflowY: 'auto' }}
          onClick={({ key }) => navigate(`/${key}`)}
        />
      </Sider>

      <Layout>
        <Header
          style={{
            padding: '0 16px',
            background: token.colorBgContainer,
            borderBottom: `1px solid ${token.colorBorderSecondary}`,
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'space-between',
          }}
        >
          <div
            style={{ cursor: 'pointer', fontSize: 18 }}
            onClick={() => setCollapsed(!collapsed)}
          >
            {collapsed ? <MenuUnfoldOutlined /> : <MenuFoldOutlined />}
          </div>

          <Dropdown menu={userMenu} placement="bottomRight">
            <div style={{ cursor: 'pointer', display: 'flex', alignItems: 'center', gap: 8 }}>
              <Avatar size="small" style={{ background: token.colorPrimary }}>
                {user?.userName?.[0] ?? 'U'}
              </Avatar>
              <Typography.Text>{user?.userName}</Typography.Text>
            </div>
          </Dropdown>
        </Header>

        <Content
          style={{
            margin: 16,
            padding: 16,
            background: token.colorBgContainer,
            borderRadius: token.borderRadius,
            minHeight: 'calc(100vh - 96px)',
            overflow: 'auto',
          }}
        >
          <Outlet />
        </Content>
      </Layout>
    </Layout>
  )
}
