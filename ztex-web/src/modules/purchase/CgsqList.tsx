import { useState, useRef } from 'react'
import { Button, Space, Input, Tag, Popconfirm, Typography, Select, message } from 'antd'
import { PlusOutlined, EditOutlined, DeleteOutlined, ReloadOutlined } from '@ant-design/icons'
import { AgGridReact } from 'ag-grid-react'
import type { ColDef, IGetRowsParams } from 'ag-grid-community'
import { cgsqApi, type CgsqListItem } from '@/api/cgsq'
import CgsqEdit from './CgsqEdit'

const { Title } = Typography

export default function CgsqList() {
  const gridRef = useRef<AgGridReact>(null)
  const [searchText, setSearchText] = useState('')
  const [filterCompleted, setFilterCompleted] = useState<boolean | undefined>()
  const [drawerOpen, setDrawerOpen] = useState(false)
  const [editId, setEditId] = useState<string | null>(null)

  function refreshGrid() {
    gridRef.current?.api?.refreshInfiniteCache()
  }

  function openCreate() {
    setEditId(null)
    setDrawerOpen(true)
  }

  function openEdit(uuid: string) {
    setEditId(uuid)
    setDrawerOpen(true)
  }

  function onSaved() {
    setDrawerOpen(false)
    refreshGrid()
  }

  async function handleDelete(uuid: string) {
    try {
      await cgsqApi.delete(uuid)
      message.success('申请已删除')
      refreshGrid()
    } catch {
      message.error('删除失败')
    }
  }

  const colDefs: ColDef<CgsqListItem>[] = [
    {
      field: '申请日期', headerName: '申请日期', width: 105,
      valueFormatter: p => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '申请部门', headerName: '申请部门', width: 100 },
    { field: '申请人', headerName: '申请人', width: 80 },
    { field: '订单号', headerName: '订单号', width: 120 },
    { field: '客户简称', headerName: '客户简称', width: 120 },
    { field: '业务员名称', headerName: '业务员', width: 80 },
    {
      field: '签审状态', headerName: '签审', width: 80,
      cellRenderer: (p: any) => p.value
        ? <Tag color="processing">{p.value}</Tag>
        : null,
    },
    {
      field: '完成', headerName: '完成', width: 65,
      cellRenderer: (p: any) => (
        <Tag color={p.value ? 'success' : 'default'}>{p.value ? '完成' : '-'}</Tag>
      ),
    },
    {
      field: '提交', headerName: '提交', width: 65,
      cellRenderer: (p: any) => (
        <Tag color={p.value ? 'blue' : 'default'}>{p.value ? '已提交' : '-'}</Tag>
      ),
    },
    {
      headerName: '操作', width: 110, pinned: 'right', sortable: false,
      cellRenderer: (p: any) => {
        const c: CgsqListItem = p.data
        if (!c) return null
        return (
          <Space size={4}>
            <Button size="small" icon={<EditOutlined />} onClick={() => openEdit(c.uuid)} />
            <Popconfirm
              title="确认删除此采购申请？"
              onConfirm={() => handleDelete(c.uuid)}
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
        const result = await cgsqApi.list({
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
        <Title level={4} style={{ margin: 0 }}>采购申请</Title>
        <Space>
          <Input.Search
            placeholder="搜索申请人/客户简称/订单号"
            allowClear style={{ width: 260 }}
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
          <Button type="primary" icon={<PlusOutlined />} onClick={openCreate}>新建申请</Button>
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
          overlayNoRowsTemplate="<span>暂无采购申请</span>"
        />
      </div>

      <CgsqEdit
        open={drawerOpen}
        uuid={editId}
        onClose={() => setDrawerOpen(false)}
        onSaved={onSaved}
      />
    </div>
  )
}
