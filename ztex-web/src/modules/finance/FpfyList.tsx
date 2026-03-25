import { useState } from 'react'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { fpfyApi } from '@/api/fpfy'
import FpfyEdit from './FpfyEdit'

export default function FpfyList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs: ColDef[] = [
    { field: '发票号', headerName: '发票号', width: 140, pinned: 'left' },
    { field: '发票日期', headerName: '日期', width: 100, valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '' },
    { field: '订单号', headerName: '订单号', width: 130 },
    { field: '客户简称', headerName: '客户简称', width: 120 },
    { field: '货代名称', headerName: '货代名称', width: 120 },
    { field: '部门名称', headerName: '部门', width: 90 },
    { field: '业务员名称', headerName: '业务员', width: 90 },
    { field: '费用总金额', headerName: '费用总额', width: 100, valueFormatter: (p: any) => p.value?.toFixed(2) ?? '' },
    { field: '输入状态', headerName: '状态', width: 90 },
  ]

  return (
    <>
      <BillListPage
        title="订单费用管理"
        formName="发票费用"
        fetchData={params => fpfyApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="发票号"
        onEdit={row => { setEditNo(row.发票号 as string); setEditOpen(true) }}
        onDelete={row => fpfyApi.delete(row.发票号 as string)}
      />
      <FpfyEdit
        open={editOpen}
        billNo={editNo}
        onClose={() => setEditOpen(false)}
        onSaved={() => setEditOpen(false)}
      />
    </>
  )
}
