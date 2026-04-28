import { useState, useCallback, useRef } from 'react'
import { Tag, Tabs, message } from 'antd'
import type { ColDef } from 'ag-grid-community'
import * as XLSX from 'xlsx'
import BillListPage from '@/components/base/BillListPage'
import { ddhApi, type DdhListItem } from '@/api/ddh'
import DdhEdit from './DdhEdit'

const columns: ColDef<DdhListItem>[] = [
  { field: '订单号', headerName: '订单号', width: 120, pinned: 'left' },
  { field: '日期', headerName: '日期', width: 100, valueFormatter: p => p.value ? p.value.slice(0, 10) : '' },
  { field: '订单来源', headerName: '订单来源', width: 100 },
  { field: '客户订单号', headerName: '客户订单号', width: 130 },
  { field: '客户简称', headerName: '客户简称', width: 120 },
  { field: '产品名称', headerName: '产品名称', width: 160 },
  { field: '数量', headerName: '数量', width: 80 },
  {
    field: '订单状态', headerName: '订单状态', width: 100,
    cellRenderer: (p: { value?: string }) => p.value ? <Tag color="blue">{p.value}</Tag> : null,
  },
  { field: '工厂交期', headerName: '工厂交期', width: 100, valueFormatter: p => p.value ? p.value.slice(0, 10) : '' },
  { field: '船期', headerName: '船期', width: 90 },
  { field: '操作人', headerName: '操作人', width: 90 },
  { field: '理单人员', headerName: '理单人员', width: 90 },
  {
    field: '工厂已完成', headerName: '工厂已完成', width: 100,
    cellRenderer: (p: { value?: boolean }) => p.value ? <Tag color="green">已完成</Tag> : null,
  },
  { field: '面料情况', headerName: '面料情况', width: 100 },
  { field: '辅料情况', headerName: '辅料情况', width: 100 },
  { field: '产品类别', headerName: '产品类别', width: 100 },
  { field: '已完成数量', headerName: '已完成数量', width: 100 },
  { field: '订单备注', headerName: '订单备注', width: 200 },
]

interface TabItem {
  key: string
  label: string
  editId: number | null
}

export default function DdhList() {
  const [activeKey, setActiveKey] = useState('list')
  const [tabs, setTabs] = useState<TabItem[]>([])
  const [refresh, setRefresh] = useState(0)
  const tabCounter = useRef(0)

  const openEditTab = useCallback((id: number | null, orderNo?: string) => {
    const isEdit = id !== null
    if (isEdit) {
      const existing = tabs.find(t => t.editId === id)
      if (existing) { setActiveKey(existing.key); return }
    }
    tabCounter.current++
    const key = `edit-${tabCounter.current}`
    const label = isEdit ? `编辑: ${orderNo ?? id}` : '新建订单号'
    setTabs(prev => [...prev, { key, label, editId: id }])
    setActiveKey(key)
  }, [tabs])

  const closeTab = (targetKey: string) => {
    setTabs(prev => prev.filter(t => t.key !== targetKey))
    setActiveKey('list')
  }

  const handleSaved = (tabKey: string) => {
    setRefresh(r => r + 1)
    closeTab(tabKey)
  }

  const handleExport = useCallback(async () => {
    try {
      message.loading({ content: '正在导出...', key: 'export' })
      const { items } = await ddhApi.list({ page: 1, pageSize: 99999 })
      const data = items.map(r => ({
        '订单号': r.订单号,
        '日期': r.日期 ? r.日期.slice(0, 10) : '',
        '订单来源': r.订单来源 ?? '',
        '客户订单号': r.客户订单号 ?? '',
        '客户简称': r.客户简称 ?? '',
        '产品名称': r.产品名称 ?? '',
        '数量': r.数量 ?? '',
        '订单状态': r.订单状态 ?? '',
        '工厂交期': r.工厂交期 ? r.工厂交期.slice(0, 10) : '',
        '船期': r.船期 ?? '',
        '操作人': r.操作人 ?? '',
        '理单人员': r.理单人员 ?? '',
        '工厂已完成': r.工厂已完成 ? '是' : '否',
        '面料情况': r.面料情况 ?? '',
        '辅料情况': r.辅料情况 ?? '',
        '产品类别': r.产品类别 ?? '',
        '已完成数量': r.已完成数量 ?? '',
        '订单备注': r.订单备注 ?? '',
      }))
      const ws = XLSX.utils.json_to_sheet(data)
      const wb = XLSX.utils.book_new()
      XLSX.utils.book_append_sheet(wb, ws, '订单号')
      XLSX.writeFile(wb, `订单号申请_${new Date().toISOString().slice(0, 10)}.xlsx`)
      message.success({ content: '导出成功', key: 'export' })
    } catch {
      message.error({ content: '导出失败', key: 'export' })
    }
  }, [])

  const tabItems = [
    {
      key: 'list',
      label: '订单号列表',
      closable: false,
      forceRender: true,
      children: (
        <BillListPage<DdhListItem>
          title="订单号申请"
          noHeader
          formName="订单号申请"
          fetchData={p => ddhApi.list(p)}
          columnDefs={columns}
          rowIdField="id"
          layoutKey="ddh"
          filterKey={refresh}
          onNew={() => openEditTab(null)}
          onEdit={row => openEditTab(row.id, row.订单号)}
          onDelete={row => ddhApi.delete(row.id).then(() => setRefresh(r => r + 1))}
          onExport={handleExport}
        />
      ),
    },
    ...tabs.map(t => ({
      key: t.key,
      label: t.label,
      closable: true,
      children: (
        <DdhEdit
          id={t.editId}
          onSaved={() => handleSaved(t.key)}
          onCancel={() => closeTab(t.key)}
        />
      ),
    })),
  ]

  return (
    <Tabs
      type="editable-card"
      hideAdd
      size="small"
      tabPosition="right"
      activeKey={activeKey}
      onChange={setActiveKey}
      onEdit={(targetKey, action) => {
        if (action === 'remove') closeTab(targetKey as string)
      }}
      items={tabItems}
      style={{ height: '100%' }}
      className="ddh-compact-tabs"
    />
  )
}
