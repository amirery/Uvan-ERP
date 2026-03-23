import { useState } from 'react'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { qcApi } from '@/api/qc'
import QcEdit from './QcEdit'

export default function QcList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editUuid, setEditUuid] = useState<string | null>(null)

  const colDefs: ColDef[] = [
    {
      field: 'uuid', headerName: '报告编号', width: 200, pinned: 'left',
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 8) + '...' : '',
    },
    {
      field: '日期', headerName: '日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '订单号', headerName: '订单号', width: 130 },
    { field: '半成品', headerName: '半成品', width: 130 },
    { field: '检验员', headerName: '检验员', width: 90 },
    { field: '部门名称', headerName: '部门', width: 100 },
    { field: '业务员名称', headerName: '业务员', width: 90 },
    { field: '签审状态', headerName: '签审', width: 90 },
  ]

  return (
    <>
      <BillListPage
        title="半成品检验报告"
        formName="半成品检验报告"
        fetchData={params => qcApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="uuid"
        onNew={() => { setEditUuid(null); setEditOpen(true) }}
        onEdit={row => { setEditUuid(row.uuid as string); setEditOpen(true) }}
        onDelete={row => qcApi.delete(row.uuid as string)}
      />
      <QcEdit
        open={editOpen}
        uuid={editUuid}
        onClose={() => setEditOpen(false)}
        onSaved={() => setEditOpen(false)}
      />
    </>
  )
}
