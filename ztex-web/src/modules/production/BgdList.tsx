import { useState } from 'react'
import { Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { bgdApi, type BgdListItem } from '@/api/bgd'
import BgdEdit from './BgdEdit'

const columns: ColDef<BgdListItem>[] = [
  { field: '报工单号', headerName: '报工单号', width: 140, pinned: 'left' },
  { field: '日期', headerName: '日期', width: 100, valueFormatter: p => p.value ? p.value.slice(0, 10) : '' },
  { field: '关联订单号', headerName: '关联订单号', width: 130 },
  { field: '生产部门', headerName: '生产部门', width: 110 },
  { field: '报工产品名称', headerName: '产品名称', width: 150 },
  { field: '报工总产量', headerName: '报工总产量', width: 100, type: 'numericColumn' },
  { field: '生产人员', headerName: '生产人员', width: 120 },
  { field: '制单人员', headerName: '制单人员', width: 100 },
  { field: '签审状态', headerName: '签审状态', width: 100 },
  {
    field: '完成', headerName: '完成', width: 80,
    cellRenderer: (p: any) => p.value ? <Tag color="green">已完成</Tag> : <Tag>未完成</Tag>
  },
]

export default function BgdList() {
  const [editNo, setEditNo] = useState<string | null>(null)
  const [editOpen, setEditOpen] = useState(false)
  const [refresh, setRefresh] = useState(0)

  return (
    <>
      <BillListPage<BgdListItem>
        title="产量报工单"
        formName="产量报工单"
        fetchData={p => bgdApi.list(p)}
        columns={columns}
        rowIdField="报工单号"
        layoutKey="bgd"
        refreshKey={refresh}
        onNew={() => { setEditNo(null); setEditOpen(true) }}
        onEdit={row => { setEditNo(row.报工单号); setEditOpen(true) }}
        onDelete={row => bgdApi.delete(row.报工单号).then(() => setRefresh(r => r + 1))}
      />
      <BgdEdit
        no={editNo}
        open={editOpen}
        onClose={() => setEditOpen(false)}
        onSaved={() => setRefresh(r => r + 1)}
      />
    </>
  )
}
