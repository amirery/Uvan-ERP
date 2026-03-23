import { useState } from 'react'
import { Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { ctdApi } from '@/api/ctd'
import CtdEdit from './CtdEdit'

export default function CtdList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs: ColDef[] = [
    { field: '生产传递单号', headerName: '生产传递单号', width: 150, pinned: 'left' },
    {
      field: '日期', headerName: '日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '订单号', headerName: '订单号', width: 130 },
    { field: '客户订单号', headerName: '客户订单号', width: 130 },
    { field: '产品名称', headerName: '产品名称', width: 160 },
    { field: '总数量', headerName: '总数量', width: 80 },
    {
      field: '交货日期', headerName: '交货日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '生产工厂', headerName: '生产工厂', width: 110 },
    { field: '业务员名称', headerName: '业务员', width: 90 },
    {
      field: '审批ok', headerName: '审批', width: 70,
      cellRenderer: (p: any) => p.value ? <Tag color="green">已审</Tag> : <Tag>待审</Tag>,
    },
    { field: '签审状态', headerName: '签审', width: 90 },
    {
      field: '完成', headerName: '完成', width: 70,
      cellRenderer: (p: any) => p.value ? <Tag color="blue">完成</Tag> : '',
    },
  ]

  return (
    <>
      <BillListPage
        title="生产传递单"
        formName="生产传递单"
        fetchData={params => ctdApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="生产传递单号"
        onNew={() => { setEditNo(null); setEditOpen(true) }}
        onEdit={row => { setEditNo(row.生产传递单号 as string); setEditOpen(true) }}
        onDelete={row => ctdApi.delete(row.生产传递单号 as string)}
      />
      <CtdEdit
        open={editOpen}
        billNo={editNo}
        onClose={() => setEditOpen(false)}
        onSaved={() => setEditOpen(false)}
      />
    </>
  )
}
