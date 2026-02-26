import { useCallback, useRef, useState } from 'react'
import { Button, Input, Tag, Popconfirm, message } from 'antd'
import { PlusOutlined, SearchOutlined } from '@ant-design/icons'
import { AgGridReact } from 'ag-grid-react'
import type { IGetRowsParams } from 'ag-grid-community'
import { bankApi } from '@/api/bank'
import BankEdit from './BankEdit'

export default function BankList() {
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
      await bankApi.delete(no)
      message.success('已删除')
      gridRef.current?.api?.refreshInfiniteCache()
    } catch {
      message.error('删除失败')
    }
  }, [])

  const columnDefs = [
    { field: '对账单号', headerName: '对账单号', width: 150,
      cellRenderer: (p: any) => (
        <Button type="link" size="small" onClick={() => openEdit(p.value)}>{p.value}</Button>
      )},
    { field: '年月', headerName: '年月', width: 80 },
    { field: '公司', headerName: '公司', width: 160 },
    { field: '制单日期', headerName: '制单日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '' },
    { field: '收入总金额', headerName: '收入', width: 110,
      valueFormatter: (p: any) => p.value?.toFixed(2) ?? '' },
    { field: '支出总金额', headerName: '支出', width: 110,
      valueFormatter: (p: any) => p.value?.toFixed(2) ?? '' },
    { field: '部门名称', headerName: '部门', width: 100 },
    { field: '业务员名称', headerName: '业务员', width: 90 },
    { field: '审核ok', headerName: '审核', width: 70,
      cellRenderer: (p: any) => p.value ? <Tag color="green">已审</Tag> : <Tag>待审</Tag> },
    { headerName: '操作', width: 80, pinned: 'right' as const, sortable: false,
      cellRenderer: (p: any) => p.data ? (
        <Popconfirm title="确定删除？" onConfirm={() => handleDelete(p.data.对账单号)} okText="是" cancelText="否">
          <Button size="small" danger>删除</Button>
        </Popconfirm>
      ) : null },
  ]

  const datasource = {
    getRows: async (params: IGetRowsParams) => {
      const page = Math.floor(params.startRow / 20) + 1
      try {
        const res = await bankApi.list({ page, pageSize: 20, search: searchRef.current })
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
          placeholder="搜索单号/公司"
          value={search}
          onChange={e => setSearch(e.target.value)}
          onPressEnter={onSearch}
          style={{ width: 220 }}
          suffix={<SearchOutlined style={{ cursor: 'pointer' }} onClick={onSearch} />}
        />
        <Button type="primary" icon={<PlusOutlined />} onClick={openNew}>新建对账单</Button>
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
      <BankEdit
        open={editOpen}
        billNo={editNo}
        onClose={() => setEditOpen(false)}
        onSaved={handleSaved}
      />
    </div>
  )
}
