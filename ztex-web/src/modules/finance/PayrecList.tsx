import { useState } from 'react'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { payrecApi } from '@/api/payrec'
import PayrecEdit from './PayrecEdit'

export default function PayrecList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs: ColDef[] = [
    { field: '付款编号', headerName: '付款编号', width: 140, pinned: 'left' },
    {
      field: '日期', headerName: '日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '账目类别', headerName: '账目类别', width: 100 },
    { field: '结算单位', headerName: '结算单位', width: 160 },
    { field: '摘要', headerName: '摘要', width: 160 },
    {
      field: '金额', headerName: '金额', width: 100,
      valueFormatter: (p: any) => p.value != null ? Number(p.value).toFixed(2) : '',
    },
    { field: '币别', headerName: '币别', width: 70 },
    { field: '付款方式', headerName: '付款方式', width: 90 },
    { field: '业务员名称', headerName: '业务员', width: 90 },
    { field: '签审状态', headerName: '签审', width: 90 },
  ]

  return (
    <>
      <BillListPage
        title="付款记录"
        formName="付款记录"
        fetchData={params => payrecApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="付款编号"
        onNew={() => { setEditNo(null); setEditOpen(true) }}
        onEdit={row => { setEditNo(row.付款编号 as string); setEditOpen(true) }}
        onDelete={row => payrecApi.delete(row.付款编号 as string)}
      />
      <PayrecEdit
        open={editOpen}
        billNo={editNo}
        onClose={() => setEditOpen(false)}
        onSaved={() => setEditOpen(false)}
      />
    </>
  )
}
