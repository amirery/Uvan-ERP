import { useState } from 'react'
import { Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { wgdApi } from '@/api/wgd'
import WgdEdit from './WgdEdit'

export default function WgdList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs: ColDef[] = [
    { field: '完工单号', headerName: '完工单号', width: 140, pinned: 'left' },
    {
      field: '日期', headerName: '日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '业务员名称', headerName: '业务员', width: 100 },
    { field: '部门名称', headerName: '部门', width: 110 },
    {
      field: '审批ok', headerName: '审批', width: 70,
      cellRenderer: (p: any) => p.value ? <Tag color="green">已审</Tag> : <Tag>待审</Tag>,
    },
    {
      field: '完成', headerName: '完成', width: 70,
      cellRenderer: (p: any) => p.value ? <Tag color="blue">完成</Tag> : '',
    },
  ]

  return (
    <>
      <BillListPage
        title="完工单"
        formName="完工单"
        fetchData={params => wgdApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="完工单号"
        onNew={() => { setEditNo(null); setEditOpen(true) }}
        onEdit={row => { setEditNo(row.完工单号 as string); setEditOpen(true) }}
        onDelete={row => wgdApi.delete(row.完工单号 as string)}
      />
      <WgdEdit
        open={editOpen}
        billNo={editNo}
        onClose={() => setEditOpen(false)}
        onSaved={() => setEditOpen(false)}
      />
    </>
  )
}
