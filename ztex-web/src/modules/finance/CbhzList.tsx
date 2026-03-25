import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { cbhzApi } from '@/api/cbhz'

const fmt2 = (p: any) => p.value != null ? Number(p.value).toFixed(2) : ''

export default function CbhzList() {
  const colDefs: ColDef[] = [
    { field: '订单号', headerName: '订单号', width: 160, pinned: 'left' },
    { field: '面料成本', headerName: '面料成本', width: 110, valueFormatter: fmt2 },
    { field: '辅料成本', headerName: '辅料成本', width: 110, valueFormatter: fmt2 },
    { field: '成品加工成本', headerName: '成品加工成本', width: 120, valueFormatter: fmt2 },
    { field: '运费金额', headerName: '运费金额', width: 110, valueFormatter: fmt2 },
    { field: '费用金额', headerName: '其他费用', width: 110, valueFormatter: fmt2 },
    { field: '订单总成本', headerName: '订单总成本', width: 120, valueFormatter: fmt2 },
  ]

  return (
    <BillListPage
      title="成本核算表"
      formName="成本"
      fetchData={params => cbhzApi.list({
        page: params.page,
        pageSize: params.pageSize,
        search: params.search as string,
      })}
      columnDefs={colDefs}
      rowIdField="订单号"
    />
  )
}
