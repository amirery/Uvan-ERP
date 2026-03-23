import { useState } from 'react'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { kpApi } from '@/api/kp'
import KpEdit from './KpEdit'

export default function KpList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs: ColDef[] = [
    { field: '单据编号', headerName: '单据编号', width: 150, pinned: 'left' },
    {
      field: '日期', headerName: '日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '结算单位', headerName: '结算单位', width: 160 },
    { field: '开票单位', headerName: '开票单位', width: 130 },
    { field: '发票号码', headerName: '发票号码', width: 120 },
    {
      field: '开票金额', headerName: '开票金额', width: 100,
      valueFormatter: (p: any) => p.value?.toFixed(2) ?? '',
    },
    { field: '开票品名', headerName: '开票品名', width: 130 },
    { field: '业务员名称', headerName: '业务员', width: 90 },
    { field: '签审状态', headerName: '签审', width: 90 },
  ]

  return (
    <>
      <BillListPage
        title="开票记录"
        formName="开票记录"
        fetchData={params => kpApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="单据编号"
        onNew={() => { setEditNo(null); setEditOpen(true) }}
        onEdit={row => { setEditNo(row.单据编号 as string); setEditOpen(true) }}
        onDelete={row => kpApi.delete(row.单据编号 as string)}
      />
      <KpEdit
        open={editOpen}
        billNo={editNo}
        onClose={() => setEditOpen(false)}
        onSaved={() => setEditOpen(false)}
      />
    </>
  )
}
