import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { smqdApi, type SmqdItem } from '@/api/smqd'

const columns: ColDef<SmqdItem>[] = [
  { field: 'scanDate', headerName: '扫码时间', width: 150, pinned: 'left', valueFormatter: p => p.value ? p.value.slice(0, 19).replace('T', ' ') : '' },
  { field: 'orderNo', headerName: '订单号', width: 130 },
  { field: 'empXm', headerName: '员工姓名', width: 100 },
  { field: 'gxMc', headerName: '工序', width: 110 },
  { field: 'depart', headerName: '部门', width: 110 },
  { field: 'empFac', headerName: '工厂', width: 110 },
  { field: 'facRoom', headerName: '车间', width: 110 },
  { field: 'qrcode', headerName: '二维码', width: 180 },
  { field: 'scm', headerName: '扫码值', width: 150 },
  { field: 'gunId', headerName: '扫码枪ID', width: 120 },
  { field: 'uuid', headerName: 'UUID', width: 220 },
]

export default function SmqdList() {
  return (
    <BillListPage<SmqdItem>
      title="工序扫码待处理"
      formName="工序扫码待处理"
      fetchData={p => smqdApi.list(p)}
      columns={columns}
      rowIdField="id"
      layoutKey="smqd"
    />
  )
}
