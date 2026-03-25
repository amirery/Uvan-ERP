import { useState } from 'react'
import { Checkbox, Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { yfzkApi } from '@/api/yfzk'

const fmt2 = (p: any) => p.value != null ? Number(p.value).toFixed(2) : ''

export default function YfzkList() {
  const [unpaidOnly, setUnpaidOnly] = useState(false)

  const colDefs: ColDef[] = [
    { field: '申请单号', headerName: '申请单号', width: 140, pinned: 'left' },
    { field: '日期', headerName: '日期', width: 100, valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '' },
    { field: '订单号', headerName: '订单号', width: 130 },
    { field: '收款单位', headerName: '收款单位', width: 150 },
    { field: '款项内容', headerName: '款项内容', width: 130 },
    { field: '币别', headerName: '币别', width: 70 },
    {
      field: '金额', headerName: '金额', width: 110, valueFormatter: fmt2,
      cellStyle: (p: any) => p.value != null && p.value > 0 ? { color: '#cf1322', fontWeight: 600 } : {},
    },
    { field: '约定付款期', headerName: '约定付款期', width: 110, valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '' },
    { field: '实际付款时间', headerName: '实际付款', width: 110, valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '' },
    {
      field: '是否已付', headerName: '状态', width: 80,
      cellRenderer: (p: any) => p.value ? <Tag color="green">已付</Tag> : <Tag color="red">未付</Tag>,
    },
    { field: '付款方式', headerName: '付款方式', width: 100 },
    { field: '申请人', headerName: '申请人', width: 90 },
    { field: '业务员名称', headerName: '业务员', width: 90 },
    { field: '签审状态', headerName: '签审状态', width: 90 },
  ]

  const extraFilters = (
    <Checkbox checked={unpaidOnly} onChange={e => setUnpaidOnly(e.target.checked)}>
      仅显示未付
    </Checkbox>
  )

  return (
    <BillListPage
      title="应付账款"
      formName="应付账款"
      fetchData={params => yfzkApi.list({
        page: params.page,
        pageSize: params.pageSize,
        search: params.search as string,
        unpaidOnly: unpaidOnly || undefined,
      })}
      columnDefs={colDefs}
      rowIdField="申请单号"
      layoutKey={unpaidOnly}
      extraFilters={extraFilters}
      filterKey={unpaidOnly}
    />
  )
}
