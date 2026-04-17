import { useState, useEffect, useMemo, useRef } from 'react'
import { Outlet, useNavigate, useLocation } from 'react-router-dom'
import { Layout, Menu, Avatar, Dropdown, Typography, Input } from 'antd'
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
  SearchOutlined,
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

// --- Pinyin first-letter mapping (covers common chars in menu labels) ---
const PINYIN_MAP: Record<string, string> = {
  '工':'g','作':'z','台':'t','销':'x','售':'s','合':'h','同':'t',
  '订':'d','单':'d','号':'h','申':'s','请':'q','外':'w','购':'g',
  '客':'k','户':'h','询':'x','价':'j','跟':'g','踪':'z','评':'p',
  '审':'s','证':'z','管':'g','理':'l','样':'y','品':'p','开':'k',
  '发':'f','采':'c','供':'g','应':'y','商':'s','报':'b','面':'m',
  '料':'l','辅':'f','成':'c','加':'j','付':'f','款':'k','生':'s',
  '产':'c','传':'c','递':'d','完':'w','计':'j','划':'h','任':'r',
  '务':'w','量':'l','入':'r','库':'k','扫':'s','码':'m','记':'j',
  '录':'l','序':'x','待':'d','处':'c','仓':'c','余':'y','额':'e',
  '丰':'f','查':'c','财':'c','银':'y','行':'h','账':'z','收':'s',
  '结':'j','汇':'h','费':'f','用':'y','本':'b','核':'h','算':'s',
  '表':'b','国':'g','物':'w','流':'l','货':'h','质':'z','检':'j',
  '验':'y','亚':'y','马':'m','逊':'x','主':'z','数':'s','据':'j',
  '档':'d','案':'a','编':'b','花':'h','型':'x','系':'x','统':'t',
  '员':'y','基':'j','础':'c','代':'d','对':'d','票':'p','半':'b',
  '存':'c','出':'c','配':'p','盘':'p','损':'s','溢':'y','调':'d',
  '拨':'b','退':'t','换':'h','修':'x','改':'g','删':'s','除':'c',
  '新':'x','建':'j','增':'z','减':'j','搜':'s','索':'s','导':'d',
  '刷':'s','关':'g','闭':'b','设':'s','置':'z','打':'d','印':'y',
  '人':'r','名':'m','称':'c','部':'b','门':'m','公':'g','司':'s',
  '抬':'t','头':'t','代':'d',
  '中':'z','总':'z','经':'j','运':'y','内':'n','容':'r','标':'b',
  '联':'l','网':'w','信':'x','息':'x','安':'a','全':'q','权':'q',
  '限':'x','角':'j','色':'s','日':'r','期':'q','格':'g',
  '应':'y','收':'s','支':'z','资':'z','金':'j','佣':'y',
  '率':'l','原':'y','始':'s','密':'m','状':'z','态':'t',
  '能':'n','功':'g',
  'P':'p','M':'m','C':'c','S':'s','K':'k','U':'u','A':'a',
}

function getPinyinInitials(text: string): string {
  return text
    .split('')
    .map(ch => PINYIN_MAP[ch] ?? ch.toLowerCase())
    .join('')
}

// Build flat list of all leaf menu items with pinyin
interface LeafItem {
  key: string
  label: string
  parentLabel: string
  pinyin: string
}

const allLeafItems: LeafItem[] = menuItems.flatMap(item => {
  if ('children' in item && item.children) {
    return item.children.map(c => ({
      key: c.key as string,
      label: c.label as string,
      parentLabel: item.label as string,
      pinyin: getPinyinInitials(c.label as string),
    }))
  }
  return [{
    key: item.key as string,
    label: item.label as string,
    parentLabel: '',
    pinyin: getPinyinInitials(item.label as string),
  }]
})

export default function AppLayout() {
  const [collapsed, setCollapsed] = useState(false)
  const [openKeys, setOpenKeys] = useState<string[]>([])
  const [searchText, setSearchText] = useState('')
  const navigate = useNavigate()
  const location = useLocation()
  const user = useAuthStore((s) => s.user)
  const clearAuth = useAuthStore((s) => s.clearAuth)
  const searchInputRef = useRef<HTMLInputElement>(null)

  const currentKey = location.pathname.replace(/^\//, '')

  useEffect(() => {
    const group = currentKey.split('/')[0]
    if (group) setOpenKeys(prev => prev.includes(group) ? prev : [...prev, group])
  }, [currentKey])

  const handleLogout = async () => {
    await authApi.logout().catch(() => {})
    clearAuth()
    navigate('/login', { replace: true })
  }

  // Search results
  const searchResults = useMemo(() => {
    if (!searchText.trim()) return []
    const q = searchText.trim().toLowerCase()
    return allLeafItems.filter(item =>
      item.label.toLowerCase().includes(q) ||
      item.pinyin.includes(q) ||
      item.parentLabel.toLowerCase().includes(q)
    )
  }, [searchText])

  const handleSearchSelect = (key: string) => {
    setSearchText('')
    navigate(`/${key}`)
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
        {/* Logo */}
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
            width: 28, height: 28, borderRadius: 8,
            background: 'linear-gradient(135deg, #4f46e5 0%, #7c3aed 100%)',
            display: 'flex', alignItems: 'center', justifyContent: 'center',
            flexShrink: 0, fontSize: 14, fontWeight: 700, color: 'white',
          }}>Z</div>
          {!collapsed && (
            <Typography.Text strong style={{ fontSize: 15, color: 'white', letterSpacing: 1 }}>
              ZTEX ERP
            </Typography.Text>
          )}
        </div>

        {/* Search box */}
        {!collapsed && (
          <div style={{ padding: '10px 12px 4px', position: 'relative' }}>
            <Input
              ref={searchInputRef as any}
              size="small"
              placeholder="搜索功能..."
              prefix={<SearchOutlined style={{ color: 'rgba(255,255,255,0.4)' }} />}
              allowClear
              value={searchText}
              onChange={e => setSearchText(e.target.value)}
              style={{
                background: 'rgba(255,255,255,0.08)',
                borderColor: 'rgba(255,255,255,0.12)',
                color: '#fff',
              }}
            />
            {/* Search dropdown */}
            {searchResults.length > 0 && (
              <div style={{
                position: 'absolute',
                top: '100%',
                left: 12,
                right: 12,
                zIndex: 1000,
                background: '#1f1f1f',
                border: '1px solid rgba(255,255,255,0.15)',
                borderRadius: 6,
                maxHeight: 320,
                overflowY: 'auto',
                boxShadow: '0 6px 20px rgba(0,0,0,0.4)',
              }}>
                {searchResults.map(item => (
                  <div
                    key={item.key}
                    onClick={() => handleSearchSelect(item.key)}
                    style={{
                      padding: '8px 12px',
                      cursor: 'pointer',
                      borderBottom: '1px solid rgba(255,255,255,0.06)',
                      color: '#d9d9d9',
                      fontSize: 13,
                      transition: 'background 0.15s',
                    }}
                    onMouseEnter={e => (e.currentTarget.style.background = 'rgba(79,70,229,0.3)')}
                    onMouseLeave={e => (e.currentTarget.style.background = 'transparent')}
                  >
                    <div style={{ fontWeight: 500 }}>{item.label}</div>
                    {item.parentLabel && (
                      <div style={{ fontSize: 11, color: 'rgba(255,255,255,0.35)', marginTop: 2 }}>
                        {item.parentLabel}
                      </div>
                    )}
                  </div>
                ))}
              </div>
            )}
          </div>
        )}

        <Menu
          mode="inline"
          theme="dark"
          selectedKeys={[currentKey]}
          openKeys={openKeys}
          onOpenChange={setOpenKeys}
          items={menuItems}
          style={{ borderRight: 0, height: collapsed ? 'calc(100vh - 57px)' : 'calc(100vh - 97px)', overflowY: 'auto' }}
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
                  fontSize: 13, fontWeight: 600,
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
