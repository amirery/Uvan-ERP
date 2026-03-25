import { useState } from 'react'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { gysApi } from '@/api/gys'
import GysEdit from './GysEdit'

export default function GysList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editId, setEditId] = useState<string | null>(null)

  const colDefs: ColDef[] = [
    { field: '供应商编号', headerName: '供应商编号', width: 120, pinned: 'left' },
    { field: '供应商名称', headerName: '供应商名称', width: 200 },
    { field: '供应商类型', headerName: '类型', width: 100 },
    { field: '联系人', headerName: '联系人', width: 100 },
    { field: '联系电话', headerName: '联系电话', width: 130 },
    { field: '供应商地址', headerName: '地址', width: 200 },
    { field: '业务员名称', headerName: '业务员', width: 90 },
    { field: '填表日期', headerName: '填表日期', width: 100, valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '' },
    { field: '签审状态', headerName: '签审状态', width: 90 },
  ]

  return (
    <>
      <BillListPage
        title="供应商管理"
        formName="供应商"
        fetchData={params => gysApi.list({ page: params.page, pageSize: params.pageSize, search: params.search as string })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="供应商id"
        onNew={() => { setEditId(null); setEditOpen(true) }}
        onEdit={row => { setEditId((row as any).供应商id as string); setEditOpen(true) }}
        onDelete={row => gysApi.delete((row as any).供应商id as string)}
      />
      <GysEdit open={editOpen} itemId={editId} onClose={() => setEditOpen(false)} onSaved={() => setEditOpen(false)} />
    </>
  )
}
