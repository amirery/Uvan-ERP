import { useState } from 'react'
import { Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { bankhzbApi } from '@/api/bankhzb'
import BankhzbEdit from './BankhzbEdit'

export default function BankhzbList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs: ColDef[] = [
    { field: '对账单号', headerName: '对账单号', width: 150, pinned: 'left' },
    {
      field: '制单日期',
      headerName: '制单日期',
      width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '年月', headerName: '年月', width: 80 },
    { field: '公司', headerName: '公司', width: 160 },
    {
      field: '收入总金额',
      headerName: '收入总金额',
      width: 120,
      cellStyle: { textAlign: 'right', color: '#16a34a' },
      valueFormatter: (p: any) => p.value != null ? Number(p.value).toFixed(2) : '',
    },
    {
      field: '支出总金额',
      headerName: '支出总金额',
      width: 120,
      cellStyle: { textAlign: 'right', color: '#dc2626' },
      valueFormatter: (p: any) => p.value != null ? Number(p.value).toFixed(2) : '',
    },
    {
      field: '审核ok',
      headerName: '审核',
      width: 90,
      cellRenderer: (p: any) => (
        p.value ? <Tag color="green">已审核</Tag> : <Tag color="orange">待审核</Tag>
      ),
    },
    { field: '业务员名称', headerName: '业务员', width: 100 },
  ]

  return (
    <>
      <BillListPage
        title="银行对账汇总"
        formName="银行对账汇总"
        fetchData={params => bankhzbApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="对账单号"
        showDateFilter={true}
        onNew={() => { setEditNo(null); setEditOpen(true) }}
        onEdit={row => { setEditNo((row['对账单号'] ?? row['瀵硅处鍗曞彿']) as string); setEditOpen(true) }}
        onDelete={row => bankhzbApi.delete((row['对账单号'] ?? row['瀵硅处鍗曞彿']) as string)}
      />
      <BankhzbEdit
        open={editOpen}
        no={editNo}
        onClose={() => setEditOpen(false)}
        onSaved={() => { setEditOpen(false) }}
      />
    </>
  )
}
