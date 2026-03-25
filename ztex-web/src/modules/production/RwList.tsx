import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { rwApi, type RwItem } from '@/api/rw'

const columns: ColDef<RwItem>[] = [
  { field: '生产传递单号', headerName: '生产传递单号', width: 140, pinned: 'left' },
  { field: '订单号', headerName: '订单号', width: 130 },
  { field: '日期', headerName: '日期', width: 100, valueFormatter: p => p.value ? p.value.slice(0, 10) : '' },
  { field: '生产工厂', headerName: '生产工厂', width: 120 },
  { field: '生产工序', headerName: '生产工序', width: 120 },
  { field: '产品编号', headerName: '产品编号', width: 120 },
  { field: '中文名称', headerName: '产品名称', width: 150 },
  { field: '产品款式', headerName: '产品款式', width: 100 },
  { field: '产品规格', headerName: '产品规格', width: 100 },
  { field: '花型中文名称', headerName: '花型', width: 120 },
  { field: '颜色', headerName: '颜色', width: 90 },
  { field: '数量', headerName: '数量', width: 80, type: 'numericColumn' },
  { field: '生产数量', headerName: '生产数量', width: 90, type: 'numericColumn' },
  { field: '数量单位', headerName: '单位', width: 70 },
  { field: '条码数', headerName: '条码数', width: 80, type: 'numericColumn' },
  { field: '打印数', headerName: '打印数', width: 80, type: 'numericColumn' },
  { field: '下单人', headerName: '下单人', width: 90 },
  { field: '工厂交货日期', headerName: '交货日期', width: 100, valueFormatter: p => p.value ? p.value.slice(0, 10) : '' },
  { field: '已扫码工序', headerName: '已扫码工序', width: 150 },
]

export default function RwList() {
  return (
    <BillListPage<RwItem>
      title="生产任务"
      formName="生产任务"
      fetchData={p => rwApi.list(p)}
      columns={columns}
      rowIdField="id"
      layoutKey="rw"
    />
  )
}
