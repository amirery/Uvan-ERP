import { useState } from 'react'
import { Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { jhApi } from '@/api/jh'
import JhEdit from './JhEdit'

export default function JhList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs: ColDef[] = [
    { field: '收款编号', headerName: '收款编号', width: 130, pinned: 'left' },
    { field: '日期', headerName: '日期', width: 100, valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '' },
    { field: '外销发票号', headerName: '外销发票号', width: 130 },
    { field: '外销合同号', headerName: '外销合同号', width: 130 },
    { field: '客户简称', headerName: '客户简称', width: 120 },
    { field: '收款类型', headerName: '收款类型', width: 100 },
    { field: '美金金额', headerName: '美金金额', width: 100, valueFormatter: (p: any) => p.value?.toFixed(2) ?? '' },
    { field: '美金汇率', headerName: '汇率', width: 85, valueFormatter: (p: any) => p.value?.toFixed(4) ?? '' },
    { field: '结汇日期', headerName: '结汇日期', width: 100, valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '' },
    { field: '人民币金额', headerName: '人民币金额', width: 110, valueFormatter: (p: any) => p.value?.toFixed(2) ?? '' },
    { field: '业务员名称', headerName: '业务员', width: 90 },
    {
      field: '提交', headerName: '提交', width: 75,
      cellRenderer: (p: any) => p.value ? <Tag color="blue">已提交</Tag> : <Tag>未提交</Tag>,
    },
    { field: '签审状态', headerName: '签审状态', width: 90 },
  ]

  return (
    <>
      <BillListPage
        title="结汇记录"
        formName="结汇记录"
        fetchData={params => jhApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="收款编号"
        onNew={() => { setEditNo(null); setEditOpen(true) }}
        onEdit={row => { setEditNo(row.收款编号 as string); setEditOpen(true) }}
        onDelete={row => jhApi.delete(row.收款编号 as string)}
      />
      <JhEdit
        open={editOpen}
        billNo={editNo}
        onClose={() => setEditOpen(false)}
        onSaved={() => setEditOpen(false)}
      />
    </>
  )
}
