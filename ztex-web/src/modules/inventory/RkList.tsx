import { useState } from 'react'
import { Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { rkApi } from '@/api/rk'
import RkEdit from './RkEdit'

export default function RkList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs: ColDef[] = [
    { field: '入库单号', headerName: '入库单号', width: 130, pinned: 'left' },
    {
      field: '日期', headerName: '日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '仓库名称', headerName: '仓库', width: 100 },
    { field: '产品类型', headerName: '产品类型', width: 100 },
    { field: '工厂简称', headerName: '工厂', width: 110 },
    { field: '订单号', headerName: '订单号', width: 130 },
    { field: '业务员名称', headerName: '业务员', width: 90 },
    {
      field: '审核ok', headerName: '审核', width: 70,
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
        title="入库单"
        formName="入库单"
        fetchData={params => rkApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="入库单号"
        onNew={() => { setEditNo(null); setEditOpen(true) }}
        onEdit={row => { setEditNo(row.入库单号 as string); setEditOpen(true) }}
        onDelete={row => rkApi.delete(row.入库单号 as string)}
      />
      <RkEdit
        open={editOpen}
        billNo={editNo}
        onClose={() => setEditOpen(false)}
        onSaved={() => setEditOpen(false)}
      />
    </>
  )
}
