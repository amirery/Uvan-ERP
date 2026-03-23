import { useState } from 'react'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { amzSkuApi } from '@/api/amzSku'
import AmzSkuEdit from './AmzSkuEdit'

export default function AmzSkuList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editFnsku, setEditFnsku] = useState<string | null>(null)

  const colDefs: ColDef[] = [
    { field: 'fnsku', headerName: 'FNSKU', width: 150, pinned: 'left' },
    { field: 'sku', headerName: 'SKU', width: 130 },
    { field: '产品中文名称', headerName: '产品名称', width: 160 },
    { field: '尺寸', headerName: '尺寸', width: 90 },
    { field: '装箱数', headerName: '装箱数', width: 75 },
    {
      field: '不含税单价', headerName: '单价', width: 90,
      valueFormatter: (p: any) => p.value != null ? Number(p.value).toFixed(4) : '',
    },
    { field: 'asin', headerName: 'ASIN', width: 130 },
  ]

  return (
    <>
      <BillListPage
        title="AMZ SKU"
        formName="AMZ SKU"
        fetchData={params => amzSkuApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="fnsku"
        onNew={() => { setEditFnsku(null); setEditOpen(true) }}
        onEdit={row => { setEditFnsku(row.fnsku as string); setEditOpen(true) }}
        onDelete={row => amzSkuApi.delete(row.fnsku as string)}
      />
      <AmzSkuEdit
        open={editOpen}
        fnsku={editFnsku}
        onClose={() => setEditOpen(false)}
        onSaved={() => setEditOpen(false)}
      />
    </>
  )
}
