import { useCallback, useRef, useState } from 'react'
import { Button, Input, Tag, Popconfirm, message } from 'antd'
import { PlusOutlined, SearchOutlined } from '@ant-design/icons'
import { AgGridReact } from 'ag-grid-react'
import type { IGetRowsParams } from 'ag-grid-community'
import { ctdApi } from '@/api/ctd'
import CtdEdit from './CtdEdit'

export default function CtdList() {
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
      await ctdApi.delete(no)
      message.success('已删除')
      gridRef.current?.api?.refreshInfiniteCache()
    } catch {
      message.error('删除失败')
    }
  }, [])

  const columnDefs = [
    { field: '生产传递单号', headerName: '生产传递单号', width: 150,
      cellRenderer: (p: any) => (
        <Button type="link" size="small" onClick={() => openEdit(p.value)}>{p.value}</Button>
      )},
    { field: '日期', headerName: '日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '' },
    { field: '订单号', headerName: '订单号', width: 130 },
    { field: '客户订单号', headerName: '客户订单号', width: 130 },
    { field: '产品名称', headerName: '产品名称', width: 160 },
    { field: '总数量', headerName: '总数量', width: 80 },
    { field: '交货日期', headerName: '交货日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '' },
    { field: '生产工厂', headerName: '生产工厂', width: 110 },
    { field: '业务员名称', headerName: '业务员', width: 90 },
    { field: '审批ok', headerName: '审批', width: 70,
      cellRenderer: (p: any) => p.value ? <Tag color="green">已审</Tag> : <Tag>待审</Tag> },
    { field: '签审状态', headerName: '签审', width: 90 },
    { field: '完成', headerName: '完成', width: 70,
      cellRenderer: (p: any) => p.value ? <Tag color="blue">完成</Tag> : '' },
    { headerName: '操作', width: 80, pinned: 'right' as const, sortable: false,
      cellRenderer: (p: any) => p.data ? (
        <Popconfirm title="确定删除？" onConfirm={() => handleDelete(p.data.生产传递单号)} okText="是" cancelText="否">
          <Button size="small" danger>删除</Button>
        </Popconfirm>
      ) : null },
  ]

  const datasource = {
    getRows: async (params: IGetRowsParams) => {
      const page = Math.floor(params.startRow / 20) + 1
      try {
        const res = await ctdApi.list({ page, pageSize: 20, search: searchRef.current })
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
          placeholder="搜索单号/订单号/产品名称"
          value={search}
          onChange={e => setSearch(e.target.value)}
          onPressEnter={onSearch}
          style={{ width: 260 }}
          suffix={<SearchOutlined style={{ cursor: 'pointer' }} onClick={onSearch} />}
        />
        <Button type="primary" icon={<PlusOutlined />} onClick={openNew}>新建生产传递单</Button>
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
      <CtdEdit
        open={editOpen}
        billNo={editNo}
        onClose={() => setEditOpen(false)}
        onSaved={handleSaved}
      />
    </div>
  )
}
