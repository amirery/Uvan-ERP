import { useState } from 'react'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { wlbmApi } from '@/api/wlbm'
import WlbmEdit from './WlbmEdit'

export default function WlbmList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editId, setEditId] = useState<string | null>(null)

  const colDefs: ColDef[] = [
    { field: '物料编码', headerName: '物料编码', width: 130, pinned: 'left' },
    { field: '物料名称', headerName: '物料名称', width: 150 },
    { field: '物料类别', headerName: '类别', width: 100 },
    { field: '物料单位', headerName: '单位', width: 70 },
    { field: '面料名称', headerName: '面料名称', width: 130 },
    { field: '克重', headerName: '克重', width: 80 },
    { field: '门幅', headerName: '门幅', width: 80 },
    { field: '颜色', headerName: '颜色', width: 90 },
    { field: '材质', headerName: '材质', width: 100 },
    { field: '供应商', headerName: '供应商', width: 130 },
    { field: '新建日期', headerName: '新建日期', width: 100, valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '' },
  ]

  return (
    <>
      <BillListPage
        title="物料编码库"
        formName="物料"
        fetchData={params => wlbmApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="mtuuid"
        onNew={() => { setEditId(null); setEditOpen(true) }}
        onEdit={row => { setEditId((row as any).mtuuid as string); setEditOpen(true) }}
        onDelete={row => wlbmApi.delete((row as any).mtuuid as string)}
      />
      <WlbmEdit
        open={editOpen}
        itemId={editId}
        onClose={() => setEditOpen(false)}
        onSaved={() => setEditOpen(false)}
      />
    </>
  )
}
