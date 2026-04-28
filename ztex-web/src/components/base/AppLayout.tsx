import { useState, useEffect, useMemo, useRef, lazy, Suspense, useCallback } from 'react'
import { useNavigate, useLocation } from 'react-router-dom'
import { Layout, Menu, Dropdown, Typography, Input, Tabs, Spin } from 'antd'
import { systemApi, type SystemInfo } from '@/api/system'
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

const { Sider, Content } = Layout

// ── Route Component Map (defined outside component for stable lazy refs) ──────
const ROUTE_COMPONENTS = {
  'dashboard':           lazy(() => import('@/modules/admin/Dashboard')),
  'sales/ddh':          lazy(() => import('@/modules/sales/DdhList')),
  'sales/wxht':         lazy(() => import('@/modules/sales/WxhtList')),
  'sales/cgjght':       lazy(() => import('@/modules/sales/CgjghtList')),
  'sales/xsht':         lazy(() => import('@/modules/sales/XshtList')),
  'sales/xjd':          lazy(() => import('@/modules/sales/XjdList')),
  'sales/khgz':         lazy(() => import('@/modules/sales/KhgzList')),
  'sales/ddpsb':        lazy(() => import('@/modules/sales/DdpsbList')),
  'sales/dz':           lazy(() => import('@/modules/sales/DzList')),
  'sales/ypkfd':        lazy(() => import('@/modules/sales/YpkfdList')),
  'purchase/cgsq':      lazy(() => import('@/modules/purchase/CgsqList')),
  'purchase/gysbj':     lazy(() => import('@/modules/purchase/GysbjList')),
  'purchase/mldg':      lazy(() => import('@/modules/purchase/MldgList')),
  'purchase/flcg':      lazy(() => import('@/modules/purchase/FlcgList')),
  'purchase/cpjg':      lazy(() => import('@/modules/purchase/CpjgList')),
  'purchase/payreq':    lazy(() => import('@/modules/purchase/PayreqList')),
  'production/ctd':     lazy(() => import('@/modules/production/CtdList')),
  'production/wgd':     lazy(() => import('@/modules/production/WgdList')),
  'production/pmc':     lazy(() => import('@/modules/production/PmcList')),
  'production/mljh':    lazy(() => import('@/modules/production/MljhList')),
  'production/fljh':    lazy(() => import('@/modules/production/FljhList')),
  'production/wfjgd':   lazy(() => import('@/modules/production/WfjgdList')),
  'production/rw':      lazy(() => import('@/modules/production/RwList')),
  'production/bgd':     lazy(() => import('@/modules/production/BgdList')),
  'production/rksm':    lazy(() => import('@/modules/production/RksmList')),
  'production/smqd':    lazy(() => import('@/modules/production/SmqdList')),
  'inventory/rk':       lazy(() => import('@/modules/inventory/RkList')),
  'inventory/ck':       lazy(() => import('@/modules/inventory/CkList')),
  'inventory/balance':  lazy(() => import('@/modules/inventory/BalanceList')),
  'inventory/kufeng':   lazy(() => import('@/modules/inventory/KufengList')),
  'inventory/cprkd':    lazy(() => import('@/modules/inventory/CprkdList')),
  'inventory/cpckd':    lazy(() => import('@/modules/inventory/CpckdList')),
  'finance/bank':       lazy(() => import('@/modules/finance/BankList')),
  'finance/bankhzb':    lazy(() => import('@/modules/finance/BankhzbList')),
  'finance/shoukuan':   lazy(() => import('@/modules/finance/ShoukuanList')),
  'finance/jh':         lazy(() => import('@/modules/finance/JhList')),
  'finance/fpfy':       lazy(() => import('@/modules/finance/FpfyList')),
  'finance/cbhz':       lazy(() => import('@/modules/finance/CbhzList')),
  'finance/yszk':       lazy(() => import('@/modules/finance/YszkList')),
  'finance/yfzk':       lazy(() => import('@/modules/finance/YfzkList')),
  'finance/payrec':     lazy(() => import('@/modules/finance/PayrecList')),
  'finance/kp':         lazy(() => import('@/modules/finance/KpList')),
  'finance/fp':         lazy(() => import('@/modules/finance/FpList')),
  'shipping/fhsqd':     lazy(() => import('@/modules/shipping/FhsqdList')),
  'shipping/fhd':       lazy(() => import('@/modules/shipping/FhdList')),
  'shipping/fhjh':      lazy(() => import('@/modules/shipping/FhjhList')),
  'quality/qc':         lazy(() => import('@/modules/quality/QcList')),
  'amazon/orders':      lazy(() => import('@/modules/amazon/AmzOrderList')),
  'amazon/sku':         lazy(() => import('@/modules/amazon/AmzSkuList')),
  'amazon/ship':        lazy(() => import('@/modules/amazon/AmzShipList')),
  'admin/users':        lazy(() => import('@/modules/admin/UserManagement')),
  'admin/employees':    lazy(() => import('@/modules/admin/EmployeeList')),
  'admin/fcode':        lazy(() => import('@/modules/system/FcodePage')),
  'admin/gsth':         lazy(() => import('@/modules/system/GsthPage')),
  'master/customers':   lazy(() => import('@/modules/admin/CustomerManagement')),
  'master/products':    lazy(() => import('@/modules/admin/ProductList')),
  'master/wlbm':        lazy(() => import('@/modules/system/WlbmList')),
  'master/hxk':         lazy(() => import('@/modules/system/HxkList')),
  'master/gys':         lazy(() => import('@/modules/system/GysList')),
} as const

type RouteKey = keyof typeof ROUTE_COMPONENTS

// ── Menu definition ───────────────────────────────────────────────────────────
const menuItems = [
  { key: 'dashboard', label: '工作台', icon: <DashboardOutlined /> },
  {
    key: 'sales', label: '销售管理', icon: <ShoppingOutlined />,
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

const leafKeys = new Set<string>(
  menuItems.flatMap(item =>
    'children' in item && item.children
      ? item.children.map(c => c.key as string)
      : [item.key as string]
  )
)

// ── Get menu label from key ───────────────────────────────────────────────────
function getMenuLabel(key: string): string {
  for (const item of menuItems) {
    if ('children' in item && item.children) {
      const child = item.children.find(c => c.key === key)
      if (child) return child.label as string
    }
    if (item.key === key) return item.label as string
  }
  return key
}

// ── Pinyin search ─────────────────────────────────────────────────────────────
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
  '员':'y','基':'j','础':'c','对':'d','票':'p','半':'b',
  '存':'c','出':'c','配':'p','盘':'p','损':'s','溢':'y','调':'d',
  '拨':'b','退':'t','换':'h','修':'x','改':'g','删':'s','除':'c',
  '新':'x','建':'j','增':'z','减':'j','搜':'s','索':'s','导':'d',
  '刷':'s','关':'g','闭':'b','设':'s','置':'z','打':'d','印':'y',
  '人':'r','名':'m','称':'c','部':'b','门':'m','公':'g','司':'s',
  '抬':'t','头':'t','代':'d',
  '中':'z','总':'z','经':'j','运':'y','内':'n','容':'r','标':'b',
  '联':'l','网':'w','信':'x','息':'x','安':'a','全':'q','权':'q',
  '限':'x','角':'j','色':'s','日':'r','期':'q','格':'g',
  '支':'z','资':'z','金':'j','佣':'y',
  '率':'l','原':'y','始':'s','密':'m','状':'z','态':'t',
  '能':'n','功':'g',
  'P':'p','M':'m','C':'c','S':'s','K':'k','U':'u','A':'a',
}

function getPinyinInitials(text: string): string {
  return text.split('').map(ch => PINYIN_MAP[ch] ?? ch.toLowerCase()).join('')
}

interface LeafItem { key: string; label: string; parentLabel: string; pinyin: string }

const allLeafItems: LeafItem[] = menuItems.flatMap(item => {
  if ('children' in item && item.children) {
    return item.children.map(c => ({
      key: c.key as string,
      label: c.label as string,
      parentLabel: item.label as string,
      pinyin: getPinyinInitials(c.label as string),
    }))
  }
  return [{ key: item.key as string, label: item.label as string, parentLabel: '', pinyin: getPinyinInitials(item.label as string) }]
})

// ── Tab entry type ────────────────────────────────────────────────────────────
interface TabEntry { key: string; label: string }

const TabLoading = () => (
  <div style={{ display: 'flex', justifyContent: 'center', alignItems: 'center', height: '100%' }}>
    <Spin size="large" />
  </div>
)

// ── AppLayout ─────────────────────────────────────────────────────────────────
export default function AppLayout() {
  const [collapsed, setCollapsed] = useState(false)
  const [openKeys, setOpenKeys] = useState<string[]>([])
  const [searchText, setSearchText] = useState('')
  const navigate = useNavigate()
  const location = useLocation()
  const user = useAuthStore((s) => s.user)
  const clearAuth = useAuthStore((s) => s.clearAuth)
  const searchInputRef = useRef<HTMLInputElement>(null)

  // ── System info (footer) ─────────────────────────────────────────────────
  const [sysInfo, setSysInfo] = useState<SystemInfo | null>(null)
  useEffect(() => {
    systemApi.info().then(setSysInfo).catch(() => {})
  }, [])

  // ── Multi-tab state ──────────────────────────────────────────────────────
  const [openTabs, setOpenTabs] = useState<TabEntry[]>([])
  const [activeTabKey, setActiveTabKey] = useState<string>('')

  // Open or switch to a tab (does not call navigate)
  const openTab = useCallback((key: string) => {
    const label = getMenuLabel(key)
    setOpenTabs(prev => prev.some(t => t.key === key) ? prev : [...prev, { key, label }])
    setActiveTabKey(key)
  }, [])

  // Close a tab
  const closeTab = useCallback((key: string) => {
    setOpenTabs(prev => {
      const idx = prev.findIndex(t => t.key === key)
      const next = prev.filter(t => t.key !== key)
      if (key === activeTabKey && next.length > 0) {
        const newKey = next[Math.max(0, idx - 1)].key
        setActiveTabKey(newKey)
        navigate(`/${newKey}`, { replace: true })
      }
      return next
    })
  }, [activeTabKey, navigate])

  // Switch active tab
  const switchTab = useCallback((key: string) => {
    setActiveTabKey(key)
    navigate(`/${key}`, { replace: true })
  }, [navigate])

  // Sync from URL (initial load + browser back/forward)
  useEffect(() => {
    const key = location.pathname.replace(/^\//, '') || 'dashboard'
    if (!(key in ROUTE_COMPONENTS)) return
    openTab(key)
    // Keep left menu open group in sync
    const group = key.split('/')[0]
    if (group) setOpenKeys(prev => prev.includes(group) ? prev : [...prev, group])
  // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [location.pathname])

  const handleLogout = async () => {
    await authApi.logout().catch(() => {})
    clearAuth()
    navigate('/login', { replace: true })
  }

  // Search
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
    openTab(key)
    navigate(`/${key}`)
  }

  const userMenu = {
    items: [
      { key: 'profile', label: '个人信息', icon: <UserOutlined /> },
      { type: 'divider' as const },
      { key: 'logout', label: '退出登录', icon: <LogoutOutlined />, danger: true },
    ],
    onClick: ({ key }: { key: string }) => { if (key === 'logout') handleLogout() },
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
        {/* Logo + username */}
        <div style={{
          height: 56,
          display: 'flex',
          alignItems: 'center',
          justifyContent: 'space-between',
          padding: '0 12px 0 14px',
          borderBottom: '1px solid rgba(255,255,255,0.08)',
          overflow: 'hidden',
        }}>
          <div style={{ display: 'flex', alignItems: 'center', gap: 8, minWidth: 0, flex: 1, overflow: 'hidden' }}>
            {!collapsed && (
              <img src="/UVAN.png" alt="UVAN" style={{ height: 28, maxWidth: 90, objectFit: 'contain', flexShrink: 0 }} />
            )}
            {!collapsed && (
              <>
                <Dropdown menu={userMenu} placement="bottomLeft">
                  <div style={{ display: 'flex', alignItems: 'center', gap: 5, cursor: 'pointer', marginLeft: 4, minWidth: 0, overflow: 'hidden' }}>
                    <div style={{
                      width: 20, height: 20, borderRadius: '50%',
                      background: 'linear-gradient(135deg, #818cf8 0%, #a78bfa 100%)',
                      display: 'flex', alignItems: 'center', justifyContent: 'center',
                      flexShrink: 0, fontSize: 11, fontWeight: 700, color: 'white',
                    }}>
                      {user?.userName?.[0]?.toUpperCase() ?? 'U'}
                    </div>
                    <Typography.Text style={{ fontSize: 12, color: 'rgba(255,255,255,0.6)', whiteSpace: 'nowrap', overflow: 'hidden', textOverflow: 'ellipsis' }}>
                      {user?.userName}
                    </Typography.Text>
                  </div>
                </Dropdown>
              </>
            )}
          </div>
          <div
            style={{ cursor: 'pointer', fontSize: 15, color: 'rgba(255,255,255,0.6)', flexShrink: 0, paddingLeft: 6 }}
            onClick={() => setCollapsed(!collapsed)}
          >
            {collapsed ? <MenuUnfoldOutlined /> : <MenuFoldOutlined />}
          </div>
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
            {searchResults.length > 0 && (
              <div style={{
                position: 'absolute', top: '100%', left: 12, right: 12, zIndex: 1000,
                background: '#1f1f1f', border: '1px solid rgba(255,255,255,0.15)',
                borderRadius: 6, maxHeight: 320, overflowY: 'auto',
                boxShadow: '0 6px 20px rgba(0,0,0,0.4)',
              }}>
                {searchResults.map(item => (
                  <div
                    key={item.key}
                    onClick={() => handleSearchSelect(item.key)}
                    style={{
                      padding: '8px 12px', cursor: 'pointer',
                      borderBottom: '1px solid rgba(255,255,255,0.06)',
                      color: '#d9d9d9', fontSize: 13, transition: 'background 0.15s',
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
          selectedKeys={[activeTabKey]}
          openKeys={openKeys}
          onOpenChange={setOpenKeys}
          items={menuItems}
          style={{ borderRight: 0, height: collapsed ? 'calc(100vh - 57px)' : 'calc(100vh - 97px)', overflowY: 'auto' }}
          onClick={({ key }) => {
            if (!leafKeys.has(key)) return
            openTab(key)
            navigate(`/${key}`)
          }}
        />
      </Sider>

      <Layout>
        <Content style={{ height: '100vh', overflow: 'hidden', display: 'flex', flexDirection: 'column', background: '#f0f2f5' }}>
          {/* Module-level tab bar */}
          <Tabs
            type="editable-card"
            hideAdd
            size="small"
            activeKey={activeTabKey}
            onChange={switchTab}
            onEdit={(targetKey, action) => {
              if (action === 'remove') closeTab(targetKey as string)
            }}
            items={openTabs.map(t => ({
              key: t.key,
              label: t.label,
              closable: openTabs.length > 1,
            }))}
            className="module-level-tabs"
            tabBarStyle={{ margin: 0, padding: '4px 8px 0', background: '#fff', borderBottom: '1px solid #e6ebf2', flexShrink: 0 }}
          />

          {/* Tab content — all mounted, inactive hidden via CSS */}
          <div style={{ flex: 1, minHeight: 0, position: 'relative', background: '#fff' }}>
            {openTabs.map(tab => {
              const Comp = ROUTE_COMPONENTS[tab.key as RouteKey]
              if (!Comp) return null
              return (
                <div
                  key={tab.key}
                  style={{
                    display: tab.key === activeTabKey ? 'flex' : 'none',
                    flexDirection: 'column',
                    height: '100%',
                    padding: '12px 16px',
                    boxSizing: 'border-box',
                    overflow: 'auto',
                  }}
                >
                  <Suspense fallback={<TabLoading />}>
                    <Comp />
                  </Suspense>
                </div>
              )
            })}
          </div>

          {/* Status bar — bottom left */}
          <div style={{
            flexShrink: 0,
            height: 22,
            padding: '0 12px',
            background: '#f0f2f5',
            borderTop: '1px solid #e6ebf2',
            display: 'flex',
            alignItems: 'center',
            gap: 16,
            fontSize: 11,
            color: '#8c94a0',
            userSelect: 'none',
          }}>
            {sysInfo ? (
              <>
                <span>连接：{sysInfo.server}：{sysInfo.database}</span>
                <span style={{ color: '#bbc3cc' }}>|</span>
                <span>版本号：{sysInfo.version}</span>
                <span style={{ color: '#bbc3cc' }}>|</span>
                <span>版权所有：{sysInfo.copyright}</span>
              </>
            ) : (
              <span style={{ color: '#c0c8d0' }}>正在加载系统信息...</span>
            )}
          </div>
        </Content>
      </Layout>
    </Layout>
  )
}
