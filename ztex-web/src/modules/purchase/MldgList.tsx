import { useState } from 'react'
import { Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { mldgApi } from '@/api/mldg'
import MldgEdit from './MldgEdit'

export default function MldgList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs: ColDef[] = [
    { field: '合同号', headerName: '合同号', width: 150, pinned: 'left' },
    { field: '订单号', headerName: '订单号', width: 130 },
    {
      field: '日期', headerName: '日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '供方简称', headerName: '供方', width: 120 },
    { field: '需方简称', headerName: '需方', width: 100 },
    { field: '交货时间', headerName: '交货时间', width: 110 },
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
        title="面料采购合同"
        formName="面料采购合同"
        fetchData={params => mldgApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="合同号"
        onNew={() => { setEditNo(null); setEditOpen(true) }}
        onEdit={row => { setEditNo(row.合同号 as string); setEditOpen(true) }}
        onDelete={row => mldgApi.delete(row.合同号 as string)}
      />
      <MldgEdit
        open={editOpen}
        billNo={editNo}
        onClose={() => setEditOpen(false)}
        onSaved={() => setEditOpen(false)}
      />
    </>
  )
}
