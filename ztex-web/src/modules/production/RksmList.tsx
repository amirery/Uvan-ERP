import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { rksmApi, type RksmItem } from '@/api/rksm'

const columns: ColDef<RksmItem>[] = [
  { field: '日期', headerName: '日期', width: 100, pinned: 'left', valueFormatter: p => p.value ? p.value.slice(0, 10) : '' },
  { field: '订单号', headerName: '订单号', width: 130 },
  { field: '流转码', headerName: '流转码', width: 160 },
  { field: '花型中文名称', headerName: '花型', width: 130 },
  { field: '颜色', headerName: '颜色', width: 90 },
  { field: '产品规格', headerName: '规格', width: 90 },
  { field: '装箱数量', headerName: '装箱数量', width: 90, type: 'numericColumn' },
  { field: '箱数', headerName: '箱数', width: 70, type: 'numericColumn' },
  { field: '合计数量', headerName: '合计数量', width: 90, type: 'numericColumn' },
  { field: '扫码人', headerName: '扫码人', width: 90 },
  { field: '码类型', headerName: '码类型', width: 90 },
  { field: '批次号', headerName: '批次号', width: 110 },
  { field: '成品入库单号', headerName: '入库单号', width: 130 },
  { field: '产品编号', headerName: '产品编号', width: 110 },
]

export default function RksmList() {
  return (
    <BillListPage<RksmItem>
      title="生产入库扫码"
      formName="生产入库扫码"
      fetchData={p => rksmApi.list(p)}
      columns={columns}
      rowIdField="id"
      layoutKey="rksm"
    />
  )
}
