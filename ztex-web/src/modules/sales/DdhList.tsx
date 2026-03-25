import { useState } from 'react'
import { Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { ddhApi, type DdhListItem } from '@/api/ddh'
import DdhEdit from './DdhEdit'

const columns: ColDef<DdhListItem>[] = [
  { field: '订单号', headerName: '订单号', width: 120, pinned: 'left' },
  { field: '日期', headerName: '日期', width: 100, valueFormatter: p => p.value ? p.value.slice(0, 10) : '' },
  { field: '订单来源', headerName: '订单来源', width: 100 },
  { field: '客户订单号', headerName: '客户订单号', width: 130 },
  { field: '客户简称', headerName: '客户简称', width: 120 },
  { field: '产品名称', headerName: '产品名称', width: 160 },
  { field: '数量', headerName: '数量', width: 80 },
  {
    field: '订单状态', headerName: '订单状态', width: 100,
    cellRenderer: (p: any) => p.value ? <Tag color="blue">{p.value}</Tag> : null,
  },
  { field: '目的港', headerName: '目的港', width: 100 },
  { field: '下单日期', headerName: '下单日期', width: 100, valueFormatter: p => p.value ? p.value.slice(0, 10) : '' },
  { field: '工厂交期', headerName: '工厂交期', width: 100, valueFormatter: p => p.value ? p.value.slice(0, 10) : '' },
  { field: '船期', headerName: '船期', width: 90 },
  { field: '加工单位', headerName: '加工单位', width: 110 },
  { field: '工厂', headerName: '工厂', width: 110 },
  { field: '操作人', headerName: '操作人', width: 90 },
  { field: '理单人员', headerName: '理单人员', width: 90 },
  { field: '部门名称', headerName: '部门', width: 90 },
  { field: '签审状态', headerName: '签审状态', width: 90 },
  {
    field: '完成', headerName: '完成', width: 70,
    cellRenderer: (p: any) => p.value ? <Tag color="green">完成</Tag> : null,
  },
]

export default function DdhList() {
  const [editId, setEditId] = useState<number | null>(null)
  const [editOpen, setEditOpen] = useState(false)
  const [refresh, setRefresh] = useState(0)

  return (
    <>
      <BillListPage<DdhListItem>
        title="订单号申请"
        formName="订单号申请"
        fetchData={p => ddhApi.list(p)}
        columns={columns}
        rowIdField="id"
        layoutKey="ddh"
        refreshKey={refresh}
        onNew={() => { setEditId(null); setEditOpen(true) }}
        onEdit={row => { setEditId(row.id); setEditOpen(true) }}
        onDelete={row => ddhApi.delete(row.id).then(() => setRefresh(r => r + 1))}
      />
      <DdhEdit
        id={editId}
        open={editOpen}
        onClose={() => setEditOpen(false)}
        onSaved={() => setRefresh(r => r + 1)}
      />
    </>
  )
}
