import { useState } from 'react'
import { Input, Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { balanceApi } from '@/api/balance'

export default function BalanceList() {
  const [filterYearMonth, setFilterYearMonth] = useState('')

  const colDefs: ColDef[] = [
    { field: '年月', headerName: '年月', width: 90 },
    { field: '产品编号', headerName: '产品编号', width: 140 },
    { field: '期初数量', headerName: '期初数量', width: 90, valueFormatter: (p: any) => p.value?.toFixed(2) ?? '' },
    { field: '期初匹数', headerName: '期初匹数', width: 85, valueFormatter: (p: any) => p.value?.toFixed(0) ?? '' },
    { field: '期初金额', headerName: '期初金额', width: 100, valueFormatter: (p: any) => p.value?.toFixed(2) ?? '' },
    { field: '本期入库数量', headerName: '入库数量', width: 85, valueFormatter: (p: any) => p.value?.toFixed(2) ?? '' },
    { field: '本期入库匹数', headerName: '入库匹数', width: 80, valueFormatter: (p: any) => p.value?.toFixed(0) ?? '' },
    { field: '本期入库金额', headerName: '入库金额', width: 100, valueFormatter: (p: any) => p.value?.toFixed(2) ?? '' },
    { field: '本期出库数量', headerName: '出库数量', width: 85, valueFormatter: (p: any) => p.value?.toFixed(2) ?? '' },
    { field: '本期出库匹数', headerName: '出库匹数', width: 80, valueFormatter: (p: any) => p.value?.toFixed(0) ?? '' },
    { field: '本期出库金额', headerName: '出库金额', width: 100, valueFormatter: (p: any) => p.value?.toFixed(2) ?? '' },
    { field: '期末数量', headerName: '期末数量', width: 90, valueFormatter: (p: any) => p.value?.toFixed(2) ?? '' },
    { field: '期末匹数', headerName: '期末匹数', width: 80, valueFormatter: (p: any) => p.value?.toFixed(0) ?? '' },
    { field: '期末金额', headerName: '期末金额', width: 100, valueFormatter: (p: any) => p.value?.toFixed(2) ?? '' },
    {
      field: '已结账', headerName: '已结账', width: 75,
      cellRenderer: (p: any) => p.value ? <Tag color="green">已结</Tag> : '',
    },
  ]

  const ymFilter = (
    <Input.Search
      size="small"
      placeholder="年月 (2026-01)"
      allowClear
      style={{ width: 140 }}
      onSearch={v => setFilterYearMonth(v)}
    />
  )

  return (
    <BillListPage
      title="库存余额"
      formName="库存余额"
      fetchData={params => balanceApi.list({
        page: params.page,
        pageSize: params.pageSize,
        search: params.search as string,
        yearMonth: filterYearMonth || undefined,
      })}
      columnDefs={colDefs}
      rowIdField="产品编号"
      extraFilters={ymFilter}
      filterKey={filterYearMonth}
    />
  )
}
