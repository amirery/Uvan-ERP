import { useState } from 'react'
import { Select, Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { shoukuanApi } from '@/api/shoukuan'
import ShoukuanEdit from './ShoukuanEdit'

export default function ShoukuanList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)
  const [filterCompleted, setFilterCompleted] = useState<boolean | undefined>()

  const colDefs: ColDef[] = [
    { field: '收款编号', headerName: '收款编号', width: 150, pinned: 'left' },
    {
      field: '日期', headerName: '日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '客户名称', headerName: '客户名称', width: 160 },
    { field: '账目类别', headerName: '账目类别', width: 100 },
    {
      field: '金额', headerName: '金额', width: 110,
      cellStyle: { textAlign: 'right' },
      valueFormatter: (p: any) => p.value != null ? Number(p.value).toFixed(2) : '',
    },
    { field: '币别', headerName: '币别', width: 70 },
    { field: '收款人', headerName: '收款人', width: 100 },
    { field: '业务员名称', headerName: '业务员', width: 90 },
    {
      field: '签审状态', headerName: '签审', width: 90,
      cellRenderer: (p: any) => p.value ? <Tag color="processing">{p.value}</Tag> : null,
    },
    {
      field: '完成', headerName: '完成', width: 70,
      cellRenderer: (p: any) => p.value ? <Tag color="success">完成</Tag> : null,
    },
  ]

  const statusFilter = (
    <Select
      placeholder="完成状态"
      allowClear
      size="small"
      style={{ width: 110 }}
      onChange={v => setFilterCompleted(v)}
    >
      <Select.Option value={false}>未完成</Select.Option>
      <Select.Option value={true}>已完成</Select.Option>
    </Select>
  )

  return (
    <>
      <BillListPage
        title="收款记录"
        formName="收款记录"
        fetchData={params => shoukuanApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
          completed: filterCompleted,
        })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="收款编号"
        extraFilters={statusFilter}
        filterKey={String(filterCompleted)}
        onNew={() => { setEditNo(null); setEditOpen(true) }}
        onEdit={row => { setEditNo(row.收款编号 as string); setEditOpen(true) }}
        onDelete={row => shoukuanApi.delete(row.收款编号 as string)}
      />
      <ShoukuanEdit
        open={editOpen}
        billNo={editNo}
        onClose={() => setEditOpen(false)}
        onSaved={() => setEditOpen(false)}
      />
    </>
  )
}
