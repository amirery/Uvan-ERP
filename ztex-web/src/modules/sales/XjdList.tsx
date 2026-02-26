import { useState, useRef } from 'react'
import { Button, Space, Input, Tag, Popconfirm, Typography, Select, message } from 'antd'
import { PlusOutlined, EditOutlined, DeleteOutlined, ReloadOutlined } from '@ant-design/icons'
import { AgGridReact } from 'ag-grid-react'
import type { ColDef, IGetRowsParams } from 'ag-grid-community'
import { xjdApi, type XjdListItem } from '@/api/xjd'
import XjdEdit from './XjdEdit'

const { Title } = Typography

export default function XjdList() {
  const gridRef = useRef<AgGridReact>(null)
  const [searchText, setSearchText] = useState('')
  const [filterCompleted, setFilterCompleted] = useState<boolean | undefined>()
  const [drawerOpen, setDrawerOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  function refreshGrid() {
    gridRef.current?.api?.refreshInfiniteCache()
  }

  function openCreate() {
    setEditNo(null)
    setDrawerOpen(true)
  }

  function openEdit(no: string) {
    setEditNo(no)
    setDrawerOpen(true)
  }

  function onSaved() {
    setDrawerOpen(false)
    refreshGrid()
  }

  async function handleDelete(no: string) {
    try {
      await xjdApi.delete(no)
      message.success('询价单已删除')
      refreshGrid()
    } catch {
      message.error('删除失败')
    }
  }

  const colDefs: ColDef<XjdListItem>[] = [
    { field: '询价单号', headerName: '询价单号', width: 130, pinned: 'left' },
    {
      field: '询价日期', headerName: '询价日期', width: 105,
      valueFormatter: p => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '客户简称', headerName: '客户简称', width: 120 },
    { field: '币别', headerName: '币别', width: 65 },
    { field: '合计数量', headerName: '合计数量', width: 90, type: 'numericColumn' },
    {
      field: '合计金额', headerName: '合计金额', width: 105, type: 'numericColumn',
      valueFormatter: p => p.value != null ? Number(p.value).toFixed(2) : '',
    },
    { field: '业务员名称', headerName: '业务员', width: 80 },
    {
      field: '是否完成', headerName: '完成', width: 65,
      cellRenderer: (p: any) => (
        <Tag color={p.value ? 'success' : 'default'}>{p.value ? '完成' : '-'}</Tag>
      ),
    },
    {
      field: '作废', headerName: '作废', width: 60,
      cellRenderer: (p: any) => p.value
        ? <Tag color="error">作废</Tag>
        : null,
    },
    {
      headerName: '操作', width: 110, pinned: 'right', sortable: false,
      cellRenderer: (p: any) => {
        const c: XjdListItem = p.data
        if (!c) return null
        return (
          <Space size={4}>
            <Button size="small" icon={<EditOutlined />} onClick={() => openEdit(c.询价单号)} />
            <Popconfirm
              title={`确认删除询价单 "${c.询价单号}"？`}
              onConfirm={() => handleDelete(c.询价单号)}
              okText="确认" cancelText="取消"
            >
              <Button size="small" danger icon={<DeleteOutlined />} />
            </Popconfirm>
          </Space>
        )
      },
    },
  ]

  const datasource = {
    getRows: async (params: IGetRowsParams) => {
      const page = Math.floor(params.startRow / 20) + 1
      try {
        const result = await xjdApi.list({
          page, pageSize: 20,
          search: searchText || undefined,
          completed: filterCompleted,
        })
        params.successCallback(result.items, result.total)
      } catch {
        params.failCallback()
      }
    },
  }

  return (
    <div style={{ height: '100%', display: 'flex', flexDirection: 'column', gap: 12 }}>
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
        <Title level={4} style={{ margin: 0 }}>客户询价单</Title>
        <Space>
          <Input.Search
            placeholder="搜索询价单号/客户简称"
            allowClear style={{ width: 240 }}
            onSearch={v => { setSearchText(v); setTimeout(refreshGrid, 0) }}
          />
          <Select
            placeholder="完成状态"
            allowClear style={{ width: 110 }}
            onChange={v => { setFilterCompleted(v); setTimeout(refreshGrid, 0) }}
          >
            <Select.Option value={false}>未完成</Select.Option>
            <Select.Option value={true}>已完成</Select.Option>
          </Select>
          <Button icon={<ReloadOutlined />} onClick={refreshGrid}>刷新</Button>
          <Button type="primary" icon={<PlusOutlined />} onClick={openCreate}>新建询价单</Button>
        </Space>
      </div>

      <div className="ag-theme-alpine" style={{ flex: 1, minHeight: 400 }}>
        <AgGridReact
          ref={gridRef}
          columnDefs={colDefs}
          rowModelType="infinite"
          datasource={datasource}
          cacheBlockSize={20}
          maxBlocksInCache={10}
          rowHeight={36}
          headerHeight={38}
          defaultColDef={{ sortable: false, resizable: true }}
          overlayNoRowsTemplate="<span>暂无询价单</span>"
        />
      </div>

      <XjdEdit
        open={drawerOpen}
        billNo={editNo}
        onClose={() => setDrawerOpen(false)}
        onSaved={onSaved}
      />
    </div>
  )
}
