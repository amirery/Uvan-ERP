import { useState } from 'react'
import { Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { dzApi } from '@/api/dz'
import DzEdit from './DzEdit'

export default function DzList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs: ColDef[] = [
    { field: '发票号', headerName: '发票号', width: 150, pinned: 'left' },
    { field: '合同号', headerName: '合同号', width: 140 },
    { field: '总金额', headerName: '总金额', width: 100, valueFormatter: (p: any) => p.value?.toFixed(2) ?? '' },
    { field: '总数量', headerName: '总数量', width: 90, valueFormatter: (p: any) => p.value?.toFixed(2) ?? '' },
    { field: '换汇率', headerName: '换汇率', width: 85, valueFormatter: (p: any) => p.value?.toFixed(4) ?? '' },
    {
      field: '结汇日期', headerName: '结汇日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '结汇金额', headerName: '结汇金额', width: 100, valueFormatter: (p: any) => p.value?.toFixed(2) ?? '' },
    { field: '审核人', headerName: '审核人', width: 90 },
    {
      field: '财务审核', headerName: '财务审核', width: 85,
      cellRenderer: (p: any) => p.value ? <Tag color="green">已审</Tag> : <Tag>待审</Tag>,
    },
  ]

  return (
    <>
      <BillListPage
        title="单证管理"
        formName="单证"
        fetchData={params => dzApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="发票号"
        onNew={() => { setEditNo(null); setEditOpen(true) }}
        onEdit={row => { setEditNo(row.发票号 as string); setEditOpen(true) }}
        onDelete={row => dzApi.delete(row.发票号 as string)}
      />
      <DzEdit
        open={editOpen}
        billNo={editNo}
        onClose={() => setEditOpen(false)}
        onSaved={() => setEditOpen(false)}
      />
    </>
  )
}
