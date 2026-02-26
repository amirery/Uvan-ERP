import { useCallback, useRef, useState } from 'react'
import { Button, Input, Popconfirm, message } from 'antd'
import { PlusOutlined, SearchOutlined, EditOutlined } from '@ant-design/icons'
import { AgGridReact } from 'ag-grid-react'
import type { IGetRowsParams } from 'ag-grid-community'
import { fpApi } from '@/api/fp'
import FpEdit from './FpEdit'

export default function FpList() {
  const gridRef = useRef<AgGridReact>(null)
  const [search, setSearch] = useState('')
  const [editOpen, setEditOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)
  const searchRef = useRef('')

  const onSearch = () => {
    searchRef.current = search
    gridRef.current?.api?.refreshInfiniteCache()
  }

  const openNew = () => { setEditNo(null); setEditOpen(true) }
  const openEdit = (no: string) => { setEditNo(no); setEditOpen(true) }
  const handleSaved = () => {
    setEditOpen(false)
    gridRef.current?.api?.refreshInfiniteCache()
  }

  const handleDelete = useCallback(async (no: string) => {
    try {
      await fpApi.delete(no)
      message.success('已删除')
      gridRef.current?.api?.refreshInfiniteCache()
    } catch {
      message.error('删除失败')
    }
  }, [])

  const columnDefs = [
    { field: '流水号', headerName: '流水号', width: 140,
      cellRenderer: (p: any) => (
        <Button type="link" size="small" onClick={() => openEdit(p.value)}>{p.value}</Button>
      )},
    { field: '制单日期', headerName: '制单日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '' },
    { field: '发票号码', headerName: '发票号码', width: 130 },
    { field: '开票日期', headerName: '开票日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '' },
    { field: '客户简称', headerName: '客户', width: 130 },
    { field: '发票金额', headerName: '发票金额', width: 100,
      valueFormatter: (p: any) => p.value?.toFixed(2) ?? '' },
    { field: '税率', headerName: '税率%', width: 70 },
    { field: '开票品名', headerName: '品名', width: 130 },
    { field: '业务员名称', headerName: '业务员', width: 90 },
    { field: '签审状态', headerName: '签审', width: 90 },
    { headerName: '操作', width: 100, pinned: 'right' as const, sortable: false,
      cellRenderer: (p: any) => p.data ? (
        <span style={{ display: 'flex', gap: 4 }}>
          <Button size="small" icon={<EditOutlined />} onClick={() => openEdit(p.data.流水号)} />
          <Popconfirm title="确定删除？" onConfirm={() => handleDelete(p.data.流水号)} okText="是" cancelText="否">
            <Button size="small" danger>删除</Button>
          </Popconfirm>
        </span>
      ) : null },
  ]

  const datasource = {
    getRows: async (params: IGetRowsParams) => {
      const page = Math.floor(params.startRow / 20) + 1
      try {
        const res = await fpApi.list({ page, pageSize: 20, search: searchRef.current })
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
          placeholder="搜索流水号/发票号/客户"
          value={search}
          onChange={e => setSearch(e.target.value)}
          onPressEnter={onSearch}
          style={{ width: 240 }}
          suffix={<SearchOutlined style={{ cursor: 'pointer' }} onClick={onSearch} />}
        />
        <Button type="primary" icon={<PlusOutlined />} onClick={openNew}>新建发票记录</Button>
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
      <FpEdit
        open={editOpen}
        billNo={editNo}
        onClose={() => setEditOpen(false)}
        onSaved={handleSaved}
      />
    </div>
  )
}
