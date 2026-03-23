import { useState } from 'react'
import { Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { bankApi } from '@/api/bank'
import BankEdit from './BankEdit'

export default function BankList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs: ColDef[] = [
    { field: '对账单号', headerName: '对账单号', width: 150, pinned: 'left' },
    { field: '年月', headerName: '年月', width: 80 },
    { field: '公司', headerName: '公司', width: 160 },
    {
      field: '制单日期', headerName: '制单日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    {
      field: '收入总金额', headerName: '收入', width: 110,
      valueFormatter: (p: any) => p.value?.toFixed(2) ?? '',
    },
    {
      field: '支出总金额', headerName: '支出', width: 110,
      valueFormatter: (p: any) => p.value?.toFixed(2) ?? '',
    },
    { field: '部门名称', headerName: '部门', width: 100 },
    { field: '业务员名称', headerName: '业务员', width: 90 },
    {
      field: '审核ok', headerName: '审核', width: 70,
      cellRenderer: (p: any) => p.value ? <Tag color="green">已审</Tag> : <Tag>待审</Tag>,
    },
  ]

  return (
    <>
      <BillListPage
        title="银行对账单"
        formName="银行对账单"
        fetchData={params => bankApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="对账单号"
        onNew={() => { setEditNo(null); setEditOpen(true) }}
        onEdit={row => { setEditNo(row.对账单号 as string); setEditOpen(true) }}
        onDelete={row => bankApi.delete(row.对账单号 as string)}
      />
      <BankEdit
        open={editOpen}
        billNo={editNo}
        onClose={() => setEditOpen(false)}
        onSaved={() => setEditOpen(false)}
      />
    </>
  )
}
