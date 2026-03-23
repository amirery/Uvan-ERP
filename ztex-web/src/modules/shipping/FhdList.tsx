import { useState } from 'react'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { fhdApi } from '@/api/fhd'
import FhdEdit from './FhdEdit'

export default function FhdList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editId, setEditId] = useState<number | null>(null)

  const colDefs: ColDef[] = [
    { field: '发货单号', headerName: '发货单号', width: 140, pinned: 'left' },
    {
      field: '日期', headerName: '日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '客户简称', headerName: '客户', width: 140 },
    {
      field: '出货日期', headerName: '出货日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    {
      field: '出货箱数', headerName: '箱数', width: 80,
      valueFormatter: (p: any) => p.value?.toFixed(0) ?? '',
    },
    { field: '业务员', headerName: '业务员', width: 90 },
    { field: '部门名称', headerName: '部门', width: 100 },
    { field: '签审状态', headerName: '签审', width: 90 },
  ]

  return (
    <>
      <BillListPage
        title="发货单"
        formName="发货单"
        fetchData={params => fhdApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="id"
        onNew={() => { setEditId(null); setEditOpen(true) }}
        onEdit={row => { setEditId(row.id as number); setEditOpen(true) }}
        onDelete={row => fhdApi.delete(row.id as number)}
      />
      <FhdEdit
        open={editOpen}
        billId={editId}
        onClose={() => setEditOpen(false)}
        onSaved={() => setEditOpen(false)}
      />
    </>
  )
}
