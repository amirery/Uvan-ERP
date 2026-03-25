import { useState } from 'react'
import { Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { flcgApi } from '@/api/flcg'
import FlcgEdit from './FlcgEdit'

export default function FlcgList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs: ColDef[] = [
    { field: '采购编号', headerName: '采购编号', width: 150, pinned: 'left' },
    { field: '订单号', headerName: '订单号', width: 130 },
    {
      field: '日期', headerName: '日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '工厂简称', headerName: '供应商', width: 130 },
    {
      field: '交货日期', headerName: '交货日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '部门名称', headerName: '部门', width: 90 },
    { field: '业务员名称', headerName: '业务员', width: 90 },
    {
      field: '审核ok', headerName: '审核', width: 80,
      cellRenderer: (p: any) => p.value ? <Tag color="green">已审</Tag> : <Tag>待审</Tag>,
    },
  ]

  return (
    <>
      <BillListPage
        title="辅料采购合同"
        formName="辅料采购合同"
        fetchData={params => flcgApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="采购编号"
        onNew={() => { setEditNo(null); setEditOpen(true) }}
        onEdit={row => { setEditNo(row.采购编号 as string); setEditOpen(true) }}
        onDelete={row => flcgApi.delete(row.采购编号 as string)}
      />
      <FlcgEdit
        open={editOpen}
        billNo={editNo}
        onClose={() => setEditOpen(false)}
        onSaved={() => setEditOpen(false)}
      />
    </>
  )
}
