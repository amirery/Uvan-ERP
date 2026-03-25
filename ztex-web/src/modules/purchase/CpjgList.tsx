import { useState } from 'react'
import { Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { cpjgApi } from '@/api/cpjg'
import CpjgEdit from './CpjgEdit'

export default function CpjgList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs: ColDef[] = [
    { field: '合同号', headerName: '合同号', width: 150, pinned: 'left' },
    { field: '订单号', headerName: '订单号', width: 130 },
    {
      field: '日期', headerName: '日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '供方简称', headerName: '供应商', width: 130 },
    { field: '品名简述', headerName: '品名', width: 150 },
    { field: '总数量', headerName: '总数量', width: 85 },
    { field: '总金额', headerName: '总金额', width: 95 },
    {
      field: '交货日期', headerName: '交货日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '部门名称', headerName: '部门', width: 90 },
    { field: '业务员名称', headerName: '业务员', width: 90 },
    { field: '审批状态', headerName: '审批状态', width: 90 },
    {
      field: '审批ok', headerName: '审批', width: 75,
      cellRenderer: (p: any) => p.value ? <Tag color="green">已审</Tag> : <Tag>待审</Tag>,
    },
  ]

  return (
    <>
      <BillListPage
        title="成品加工合同"
        formName="成品加工合同"
        fetchData={params => cpjgApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="合同号"
        onNew={() => { setEditNo(null); setEditOpen(true) }}
        onEdit={row => { setEditNo(row.合同号 as string); setEditOpen(true) }}
        onDelete={row => cpjgApi.delete(row.合同号 as string)}
      />
      <CpjgEdit
        open={editOpen}
        billNo={editNo}
        onClose={() => setEditOpen(false)}
        onSaved={() => setEditOpen(false)}
      />
    </>
  )
}
