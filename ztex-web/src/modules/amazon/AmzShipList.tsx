import { useState } from 'react'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { amzShipApi } from '@/api/amzShip'
import AmzShipEdit from './AmzShipEdit'

export default function AmzShipList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editUuid, setEditUuid] = useState<string | null>(null)

  const colDefs: ColDef[] = [
    { field: '发货批次', headerName: '发货批次', width: 130, pinned: 'left' },
    {
      field: '出货日期', headerName: '出货日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: 'fnsku', headerName: 'FNSKU', width: 130 },
    { field: 'sku', headerName: 'SKU', width: 130 },
    { field: '品名', headerName: '品名', width: 140 },
    { field: '箱数', headerName: '箱数', width: 70 },
    { field: '出货数量', headerName: '出货数量', width: 90 },
    { field: '发货人', headerName: '发货人', width: 90 },
  ]

  return (
    <>
      <BillListPage
        title="亚马逊发货"
        formName="亚马逊发货"
        fetchData={params => amzShipApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="shipuuid"
        onNew={() => { setEditUuid(null); setEditOpen(true) }}
        onEdit={row => { setEditUuid(row.shipuuid as string); setEditOpen(true) }}
        onDelete={row => amzShipApi.delete(row.shipuuid as string)}
      />
      <AmzShipEdit
        open={editOpen}
        uuid={editUuid}
        onClose={() => setEditOpen(false)}
        onSaved={() => setEditOpen(false)}
      />
    </>
  )
}
