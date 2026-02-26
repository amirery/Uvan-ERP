import { useCallback, useRef, useState } from 'react'
import { Button, Input, Popconfirm, message } from 'antd'
import { PlusOutlined, SearchOutlined, EditOutlined } from '@ant-design/icons'
import { AgGridReact } from 'ag-grid-react'
import type { IGetRowsParams } from 'ag-grid-community'
import { amzSkuApi } from '@/api/amzSku'
import AmzSkuEdit from './AmzSkuEdit'

export default function AmzSkuList() {
  const gridRef = useRef<AgGridReact>(null)
  const [search, setSearch] = useState('')
  const [editOpen, setEditOpen] = useState(false)
  const [editFnsku, setEditFnsku] = useState<string | null>(null)
  const searchRef = useRef('')

  const onSearch = () => {
    searchRef.current = search
    gridRef.current?.api?.refreshInfiniteCache()
  }

  const openNew = () => { setEditFnsku(null); setEditOpen(true) }
  const openEdit = (fnsku: string) => { setEditFnsku(fnsku); setEditOpen(true) }
  const handleSaved = () => {
    setEditOpen(false)
    gridRef.current?.api?.refreshInfiniteCache()
  }

  const handleDelete = useCallback(async (fnsku: string) => {
    try {
      await amzSkuApi.delete(fnsku)
      message.success('已删除')
      gridRef.current?.api?.refreshInfiniteCache()
    } catch {
      message.error('删除失败')
    }
  }, [])

  const columnDefs = [
    { field: 'fnsku', headerName: 'FNSKU', width: 150,
      cellRenderer: (p: any) => (
        <Button type="link" size="small" onClick={() => openEdit(p.value)}>{p.value}</Button>
      )},
    { field: 'sku', headerName: 'SKU', width: 130 },
    { field: '产品中文名称', headerName: '产品名称', width: 160 },
    { field: '尺寸', headerName: '尺寸', width: 90 },
    { field: '装箱数', headerName: '装箱数', width: 75 },
    { field: '不含税单价', headerName: '单价', width: 90,
      valueFormatter: (p: any) => p.value != null ? Number(p.value).toFixed(4) : '' },
    { field: 'asin', headerName: 'ASIN', width: 130 },
    { headerName: '操作', width: 100, pinned: 'right' as const, sortable: false,
      cellRenderer: (p: any) => p.data ? (
        <span style={{ display: 'flex', gap: 4 }}>
          <Button size="small" icon={<EditOutlined />} onClick={() => openEdit(p.data.fnsku)} />
          <Popconfirm title="确定删除？" onConfirm={() => handleDelete(p.data.fnsku)} okText="是" cancelText="否">
            <Button size="small" danger>删除</Button>
          </Popconfirm>
        </span>
      ) : null },
  ]

  const datasource = {
    getRows: async (params: IGetRowsParams) => {
      const page = Math.floor(params.startRow / 20) + 1
      try {
        const res = await amzSkuApi.list({ page, pageSize: 20, search: searchRef.current })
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
          placeholder="搜索FNSKU/SKU/产品名称"
          value={search}
          onChange={e => setSearch(e.target.value)}
          onPressEnter={onSearch}
          style={{ width: 240 }}
          suffix={<SearchOutlined style={{ cursor: 'pointer' }} onClick={onSearch} />}
        />
        <Button type="primary" icon={<PlusOutlined />} onClick={openNew}>新建SKU</Button>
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
      <AmzSkuEdit
        open={editOpen}
        fnsku={editFnsku}
        onClose={() => setEditOpen(false)}
        onSaved={handleSaved}
      />
    </div>
  )
}
