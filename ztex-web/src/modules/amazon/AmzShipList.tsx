import { useCallback, useRef, useState } from 'react'
import { Button, Input, Popconfirm, message } from 'antd'
import { PlusOutlined, SearchOutlined, EditOutlined } from '@ant-design/icons'
import { AgGridReact } from 'ag-grid-react'
import type { IGetRowsParams } from 'ag-grid-community'
import { amzShipApi } from '@/api/amzShip'
import AmzShipEdit from './AmzShipEdit'

export default function AmzShipList() {
  const gridRef = useRef<AgGridReact>(null)
  const [search, setSearch] = useState('')
  const [editOpen, setEditOpen] = useState(false)
  const [editUuid, setEditUuid] = useState<string | null>(null)
  const searchRef = useRef('')

  const onSearch = () => {
    searchRef.current = search
    gridRef.current?.api?.refreshInfiniteCache()
  }

  const openNew = () => { setEditUuid(null); setEditOpen(true) }
  const openEdit = (uuid: string) => { setEditUuid(uuid); setEditOpen(true) }
  const handleSaved = () => {
    setEditOpen(false)
    gridRef.current?.api?.refreshInfiniteCache()
  }

  const handleDelete = useCallback(async (uuid: string) => {
    try {
      await amzShipApi.delete(uuid)
      message.success('已删除')
      gridRef.current?.api?.refreshInfiniteCache()
    } catch {
      message.error('删除失败')
    }
  }, [])

  const columnDefs = [
    { field: '发货批次', headerName: '发货批次', width: 130,
      cellRenderer: (p: any) => p.data ? (
        <Button type="link" size="small" onClick={() => openEdit(p.data.shipuuid)}>{p.value || p.data.shipuuid?.slice(0, 8)}</Button>
      ) : null },
    { field: '出货日期', headerName: '出货日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '' },
    { field: 'fnsku', headerName: 'FNSKU', width: 130 },
    { field: 'sku', headerName: 'SKU', width: 130 },
    { field: '品名', headerName: '品名', width: 140 },
    { field: '箱数', headerName: '箱数', width: 70 },
    { field: '出货数量', headerName: '出货数量', width: 90 },
    { field: '发货人', headerName: '发货人', width: 90 },
    { headerName: '操作', width: 100, pinned: 'right' as const, sortable: false,
      cellRenderer: (p: any) => p.data ? (
        <span style={{ display: 'flex', gap: 4 }}>
          <Button size="small" icon={<EditOutlined />} onClick={() => openEdit(p.data.shipuuid)} />
          <Popconfirm title="确定删除？" onConfirm={() => handleDelete(p.data.shipuuid)} okText="是" cancelText="否">
            <Button size="small" danger>删除</Button>
          </Popconfirm>
        </span>
      ) : null },
  ]

  const datasource = {
    getRows: async (params: IGetRowsParams) => {
      const page = Math.floor(params.startRow / 20) + 1
      try {
        const res = await amzShipApi.list({ page, pageSize: 20, search: searchRef.current })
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
          placeholder="搜索发货批次/FNSKU/品名"
          value={search}
          onChange={e => setSearch(e.target.value)}
          onPressEnter={onSearch}
          style={{ width: 240 }}
          suffix={<SearchOutlined style={{ cursor: 'pointer' }} onClick={onSearch} />}
        />
        <Button type="primary" icon={<PlusOutlined />} onClick={openNew}>新建发货记录</Button>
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
      <AmzShipEdit
        open={editOpen}
        uuid={editUuid}
        onClose={() => setEditOpen(false)}
        onSaved={handleSaved}
      />
    </div>
  )
}
