import { useState } from 'react'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { fpApi } from '@/api/fp'
import FpEdit from './FpEdit'

export default function FpList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs: ColDef[] = [
    { field: '流水号', headerName: '流水号', width: 140, pinned: 'left' },
    {
      field: '制单日期', headerName: '制单日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '发票号码', headerName: '发票号码', width: 130 },
    {
      field: '开票日期', headerName: '开票日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '客户简称', headerName: '客户', width: 130 },
    {
      field: '发票金额', headerName: '发票金额', width: 100,
      valueFormatter: (p: any) => p.value?.toFixed(2) ?? '',
    },
    { field: '税率', headerName: '税率%', width: 70 },
    { field: '开票品名', headerName: '品名', width: 130 },
    { field: '业务员名称', headerName: '业务员', width: 90 },
    { field: '签审状态', headerName: '签审', width: 90 },
  ]

  return (
    <>
      <BillListPage
        title="发票记录"
        formName="发票记录"
        fetchData={params => fpApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="流水号"
        onNew={() => { setEditNo(null); setEditOpen(true) }}
        onEdit={row => { setEditNo(row.流水号 as string); setEditOpen(true) }}
        onDelete={row => fpApi.delete(row.流水号 as string)}
      />
      <FpEdit
        open={editOpen}
        billNo={editNo}
        onClose={() => setEditOpen(false)}
        onSaved={() => setEditOpen(false)}
      />
    </>
  )
}
