import { useState } from 'react'
import { Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { fljhApi } from '@/api/fljh'
import FljhEdit from './FljhEdit'

export default function FljhList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs: ColDef[] = [
    { field: '计划号', headerName: '计划号', width: 140, pinned: 'left' },
    { field: '订单号', headerName: '订单号', width: 130 },
    {
      field: '日期', headerName: '计划日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '客户订单号', headerName: '客户订单号', width: 130 },
    { field: '客户简称', headerName: '客户简称', width: 100 },
    {
      field: '下单日期', headerName: '下单日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '数量', headerName: '数量', width: 80 },
    { field: '加工单位', headerName: '加工单位', width: 90 },
    { field: '产品名称', headerName: '产品名称', width: 160 },
    {
      field: '工厂交期', headerName: '工厂交期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '操作人', headerName: '操作人', width: 80 },
    { field: '业务员名称', headerName: '业务员名称', width: 90 },
    { field: '签审状态', headerName: '状态', width: 90 },
    {
      field: '提交', headerName: '提交', width: 70,
      cellRenderer: (p: any) => p.value ? <Tag color="blue">已提交</Tag> : '',
    },
  ]

  return (
    <>
      <BillListPage
        title="辅料计划"
        formName="辅料计划"
        fetchData={params => fljhApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="计划号"
        onNew={() => { setEditNo(null); setEditOpen(true) }}
        onEdit={row => { setEditNo(row.计划号 as string); setEditOpen(true) }}
        onDelete={row => fljhApi.delete(row.计划号 as string)}
      />
      <FljhEdit
        open={editOpen}
        billNo={editNo}
        onClose={() => setEditOpen(false)}
        onSaved={() => setEditOpen(false)}
      />
    </>
  )
}
