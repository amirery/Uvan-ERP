import { useState } from 'react'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { amzOrderApi } from '@/api/amzOrder'
import AmzOrderEdit from './AmzOrderEdit'

export default function AmzOrderList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editId, setEditId] = useState<number | null>(null)

  const colDefs: ColDef[] = [
    { field: '订单号', headerName: '订单号', width: 140, pinned: 'left' },
    { field: '序号', headerName: '序号', width: 70 },
    {
      field: '日期', headerName: '日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '花型中文名称', headerName: '花型名称', width: 150 },
    {
      field: '数量', headerName: '数量', width: 80,
      valueFormatter: (p: any) => p.value?.toFixed(0) ?? '',
    },
    { field: 'sku', headerName: 'SKU', width: 130 },
    { field: '业务员名称', headerName: '业务员', width: 90 },
    { field: '签审状态', headerName: '签审', width: 90 },
  ]

  return (
    <>
      <BillListPage
        title="AMZ订单"
        formName="AMZ订单"
        fetchData={params => amzOrderApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="id"
        onNew={() => { setEditId(null); setEditOpen(true) }}
        onEdit={row => { setEditId(row.id as number); setEditOpen(true) }}
        onDelete={row => amzOrderApi.delete(row.id as number)}
      />
      <AmzOrderEdit
        open={editOpen}
        billId={editId}
        onClose={() => setEditOpen(false)}
        onSaved={() => setEditOpen(false)}
      />
    </>
  )
}
