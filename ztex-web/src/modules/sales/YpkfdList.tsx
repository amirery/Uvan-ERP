import { useState } from 'react'
import { Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { ypkfdApi } from '@/api/ypkfd'
import YpkfdEdit from './YpkfdEdit'

export default function YpkfdList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs: ColDef[] = [
    { field: '开发单号', headerName: '开发单号', width: 130, pinned: 'left' },
    { field: '日期', headerName: '日期', width: 100, valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '' },
    { field: '打样类型', headerName: '打样类型', width: 100 },
    { field: '品名简述', headerName: '品名简述', width: 180 },
    { field: '部门名称', headerName: '部门', width: 90 },
    { field: '业务员名称', headerName: '业务员', width: 90 },
    { field: '制单员名称', headerName: '制单员', width: 90 },
    {
      field: '提交', headerName: '提交', width: 75,
      cellRenderer: (p: any) => p.value ? <Tag color="blue">已提交</Tag> : <Tag>未提交</Tag>,
    },
    {
      field: '完成', headerName: '完成', width: 75,
      cellRenderer: (p: any) => p.value ? <Tag color="green">已完成</Tag> : <Tag>未完成</Tag>,
    },
    { field: '签审状态', headerName: '签审状态', width: 90 },
  ]

  return (
    <>
      <BillListPage
        title="样品开发单"
        formName="样品开发单"
        fetchData={params => ypkfdApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="开发单号"
        onNew={() => { setEditNo(null); setEditOpen(true) }}
        onEdit={row => { setEditNo(row.开发单号 as string); setEditOpen(true) }}
        onDelete={row => ypkfdApi.delete(row.开发单号 as string)}
      />
      <YpkfdEdit
        open={editOpen}
        billNo={editNo}
        onClose={() => setEditOpen(false)}
        onSaved={() => setEditOpen(false)}
      />
    </>
  )
}
