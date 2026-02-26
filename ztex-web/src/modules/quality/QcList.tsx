import { useCallback, useRef, useState } from 'react'
import { Button, Input, Popconfirm, message } from 'antd'
import { PlusOutlined, SearchOutlined } from '@ant-design/icons'
import { AgGridReact } from 'ag-grid-react'
import type { IGetRowsParams } from 'ag-grid-community'
import { qcApi } from '@/api/qc'
import QcEdit from './QcEdit'

export default function QcList() {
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
      await qcApi.delete(uuid)
      message.success('已删除')
      gridRef.current?.api?.refreshInfiniteCache()
    } catch {
      message.error('删除失败')
    }
  }, [])

  const columnDefs = [
    { field: 'uuid', headerName: '报告编号', width: 200,
      cellRenderer: (p: any) => (
        <Button type="link" size="small" onClick={() => openEdit(p.value)}>{p.value?.slice(0, 8)}...</Button>
      )},
    { field: '日期', headerName: '日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '' },
    { field: '订单号', headerName: '订单号', width: 130 },
    { field: '半成品', headerName: '半成品', width: 130 },
    { field: '检验员', headerName: '检验员', width: 90 },
    { field: '部门名称', headerName: '部门', width: 100 },
    { field: '业务员名称', headerName: '业务员', width: 90 },
    { field: '签审状态', headerName: '签审', width: 90 },
    { headerName: '操作', width: 80, pinned: 'right' as const, sortable: false,
      cellRenderer: (p: any) => p.data ? (
        <Popconfirm title="确定删除？" onConfirm={() => handleDelete(p.data.uuid)} okText="是" cancelText="否">
          <Button size="small" danger>删除</Button>
        </Popconfirm>
      ) : null },
  ]

  const datasource = {
    getRows: async (params: IGetRowsParams) => {
      const page = Math.floor(params.startRow / 20) + 1
      try {
        const res = await qcApi.list({ page, pageSize: 20, search: searchRef.current })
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
          placeholder="搜索订单号/检验员/半成品"
          value={search}
          onChange={e => setSearch(e.target.value)}
          onPressEnter={onSearch}
          style={{ width: 240 }}
          suffix={<SearchOutlined style={{ cursor: 'pointer' }} onClick={onSearch} />}
        />
        <Button type="primary" icon={<PlusOutlined />} onClick={openNew}>新建检验报告</Button>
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
      <QcEdit
        open={editOpen}
        uuid={editUuid}
        onClose={() => setEditOpen(false)}
        onSaved={handleSaved}
      />
    </div>
  )
}
