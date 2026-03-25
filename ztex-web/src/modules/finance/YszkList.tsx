import { useState } from 'react'
import { Checkbox } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { yszkApi } from '@/api/yszk'

const fmt2 = (p: any) => p.value != null ? Number(p.value).toFixed(2) : ''

export default function YszkList() {
  const [hasBalance, setHasBalance] = useState(false)

  const colDefs: ColDef[] = [
    { field: '合同号', headerName: '合同号', width: 150, pinned: 'left' },
    { field: '日期', headerName: '合同日期', width: 100, valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '' },
    { field: '客户简称', headerName: '客户简称', width: 120 },
    { field: '外币币别', headerName: '币别', width: 70 },
    { field: '合计金额', headerName: '合同金额', width: 110, valueFormatter: fmt2 },
    { field: '定金金额', headerName: '定金', width: 100, valueFormatter: fmt2 },
    { field: '收款金额', headerName: '已收金额', width: 110, valueFormatter: fmt2 },
    {
      field: '待收金额', headerName: '待收金额', width: 110, valueFormatter: fmt2,
      cellStyle: (p: any) => p.value != null && p.value > 0 ? { color: '#cf1322', fontWeight: 600 } : {},
    },
    { field: '收款日期', headerName: '最近收款', width: 100, valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '' },
    { field: '付款方式', headerName: '付款方式', width: 100 },
    { field: '业务员名称', headerName: '业务员', width: 90 },
    { field: '部门名称', headerName: '部门', width: 90 },
  ]

  const extraFilters = (
    <Checkbox
      checked={hasBalance}
      onChange={e => setHasBalance(e.target.checked)}
    >
      仅显示有余额
    </Checkbox>
  )

  return (
    <BillListPage
      title="应收账款（国外）"
      formName="应收账款"
      fetchData={params => yszkApi.list({
        page: params.page,
        pageSize: params.pageSize,
        search: params.search as string,
        hasBalance: hasBalance || undefined,
      })}
      columnDefs={colDefs}
      rowIdField="合同号"
      layoutKey={hasBalance}
      extraFilters={extraFilters}
      filterKey={hasBalance}
    />
  )
}
