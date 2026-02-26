import { useCallback, useRef, useState } from 'react'
import { Button, Input, Popconfirm, message } from 'antd'
import { PlusOutlined, SearchOutlined, EditOutlined } from '@ant-design/icons'
import { AgGridReact } from 'ag-grid-react'
import type { IGetRowsParams } from 'ag-grid-community'
import { amzOrderApi } from '@/api/amzOrder'
import AmzOrderEdit from './AmzOrderEdit'

export default function AmzOrderList() {
  const gridRef = useRef<AgGridReact>(null)
  const [search, setSearch] = useState('')
  const [editOpen, setEditOpen] = useState(false)
  const [editId, setEditId] = useState<number | null>(null)
  const searchRef = useRef('')

  const onSearch = () => {
    searchRef.current = search
    gridRef.current?.api?.refreshInfiniteCache()
  }

  const openNew = () => { setEditId(null); setEditOpen(true) }
  const openEdit = (id: number) => { setEditId(id); setEditOpen(true) }
  const handleSaved = () => {
    setEditOpen(false)
    gridRef.current?.api?.refreshInfiniteCache()
  }

  const handleDelete = useCallback(async (id: number) => {
    try {
      await amzOrderApi.delete(id)
      message.success('已删除')
      gridRef.current?.api?.refreshInfiniteCache()
    } catch {
      message.error('删除失败')
    }
  }, [])

  const columnDefs = [
    { field: '订单号', headerName: '订单号', width: 140,
      cellRenderer: (p: any) => p.data ? (
        <Button type="link" size="small" onClick={() => openEdit(p.data.id)}>{p.value || `ID:${p.data.id}`}</Button>
      ) : null },
    { field: '序号', headerName: '序号', width: 70 },
    { field: '日期', headerName: '日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '' },
    { field: '花型中文名称', headerName: '花型名称', width: 150 },
    { field: '数量', headerName: '数量', width: 80,
      valueFormatter: (p: any) => p.value?.toFixed(0) ?? '' },
    { field: 'sku', headerName: 'SKU', width: 130 },
    { field: '业务员名称', headerName: '业务员', width: 90 },
    { field: '签审状态', headerName: '签审', width: 90 },
    { headerName: '操作', width: 100, pinned: 'right' as const, sortable: false,
      cellRenderer: (p: any) => p.data ? (
        <span style={{ display: 'flex', gap: 4 }}>
          <Button size="small" icon={<EditOutlined />} onClick={() => openEdit(p.data.id)} />
          <Popconfirm title="确定删除？" onConfirm={() => handleDelete(p.data.id)} okText="是" cancelText="否">
            <Button size="small" danger>删除</Button>
          </Popconfirm>
        </span>
      ) : null },
  ]

  const datasource = {
    getRows: async (params: IGetRowsParams) => {
      const page = Math.floor(params.startRow / 20) + 1
      try {
        const res = await amzOrderApi.list({ page, pageSize: 20, search: searchRef.current })
        params.successCallback(res.items, res.total)
      } catch {
        params.failCallback()
      }
    }
  }

  return (
    <div style={{ height: '100%', display: 'flex', flexDirection: 'column' }}>
      <div style={{ padding: '8px 16px', display: 'flex', gap: 8, alignItems: 'center', borderBottom: '1px solid #f0f0f0' }}>
        <Input
          placeholder="搜索订单号/花型/SKU"
          value={search}
          onChange={e => setSearch(e.target.value)}
          onPressEnter={onSearch}
          style={{ width: 240 }}
          suffix={<SearchOutlined style={{ cursor: 'pointer' }} onClick={onSearch} />}
        />
        <Button type="primary" icon={<PlusOutlined />} onClick={openNew}>新建AMZ订单</Button>
      </div>
      <div className="ag-theme-alpine" style={{ flex: 1 }}>
        <AgGridReact
          ref={gridRef}
          columnDefs={columnDefs}
          rowModelType="infinite"
          datasource={datasource}
          cacheBlockSize={20}
          infiniteInitialRowCount={20}
          rowHeight={32}
          headerHeight={36}
          defaultColDef={{ sortable: false, resizable: true }}
        />
      </div>
      <AmzOrderEdit
        open={editOpen}
        billId={editId}
        onClose={() => setEditOpen(false)}
        onSaved={handleSaved}
      />
    </div>
  )
}
