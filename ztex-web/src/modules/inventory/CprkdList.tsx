import { useState } from 'react'
import { Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { cprkdApi } from '@/api/cprkd'
import CprkdEdit from './CprkdEdit'

export default function CprkdList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs: ColDef[] = [
    {
      field: '入库单号', headerName: '入库单号', width: 140, pinned: 'left',
      cellStyle: { color: '#1677ff' },
    },
    {
      field: '日期', headerName: '日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '订单号', headerName: '订单号', width: 130 },
    { field: '仓库名称', headerName: '仓库', width: 110 },
    { field: '品名简述', headerName: '品名简述', width: 150 },
    {
      field: '合计数量', headerName: '合计数量', width: 100,
      type: 'numericColumn',
      valueFormatter: (p: any) => p.value != null ? p.value.toLocaleString() : '',
    },
    {
      field: '合计金额', headerName: '合计金额', width: 110,
      type: 'numericColumn',
      valueFormatter: (p: any) => p.value != null ? p.value.toFixed(2) : '',
    },
    { field: '制单员名称', headerName: '制单员', width: 90 },
    {
      field: '签审状态', headerName: '签审状态', width: 100,
      cellRenderer: (p: any) => p.value
        ? <Tag color="blue">{p.value}</Tag>
        : <Tag>待审</Tag>,
    },
    {
      field: '完成', headerName: '完成', width: 70,
      cellRenderer: (p: any) => p.value ? <Tag color="green">完成</Tag> : '',
    },
  ]

  return (
    <>
      <BillListPage
        title="仓库成品入库单"
        formName="成品入库单"
        fetchData={params => cprkdApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="入库单号"
        onNew={() => { setEditNo(null); setEditOpen(true) }}
        onEdit={row => { setEditNo(row.入库单号 as string); setEditOpen(true) }}
        onDelete={row => cprkdApi.delete(row.入库单号 as string)}
      />
      <CprkdEdit
        open={editOpen}
        no={editNo}
        onClose={() => setEditOpen(false)}
        onSaved={() => setEditOpen(false)}
      />
    </>
  )
}
