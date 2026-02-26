import { useRef, useState } from 'react'
import { Input, Button, Tag } from 'antd'
import { SearchOutlined } from '@ant-design/icons'
import { AgGridReact } from 'ag-grid-react'
import type { IGetRowsParams } from 'ag-grid-community'
import { balanceApi } from '@/api/balance'

export default function BalanceList() {
  const gridRef = useRef<AgGridReact>(null)
  const [search, setSearch] = useState('')
  const [yearMonth, setYearMonth] = useState('')
  const searchRef = useRef('')
  const yearMonthRef = useRef('')

  const onSearch = () => {
    searchRef.current = search
    yearMonthRef.current = yearMonth
    gridRef.current?.api?.refreshInfiniteCache()
  }

  const columnDefs = [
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
    { field: '已结账', headerName: '已结账', width: 75,
      cellRenderer: (p: any) => p.value ? <Tag color="green">已结</Tag> : '' },
  ]

  const datasource = {
    getRows: async (params: IGetRowsParams) => {
      const page = Math.floor(params.startRow / 20) + 1
      try {
        const res = await balanceApi.list({
          page,
          pageSize: 20,
          search: searchRef.current || undefined,
          yearMonth: yearMonthRef.current || undefined,
        })
        params.successCallback(res.items, res.total)
      } catch {
        params.failCallback()
      }
    }
  }

  return (
    <div style={{ height: '100%', display: 'flex', flexDirection: 'column' }}>
      <div style={{ padding: '8px 16px', display: 'flex', gap: 8, alignItems: 'center', borderBottom: '1px solid #f0f0f0' }}>
        <Input
          placeholder="年月（如 2026-01）"
          value={yearMonth}
          onChange={e => setYearMonth(e.target.value)}
          onPressEnter={onSearch}
          style={{ width: 160 }}
        />
        <Input
          placeholder="搜索产品编号"
          value={search}
          onChange={e => setSearch(e.target.value)}
          onPressEnter={onSearch}
          style={{ width: 200 }}
          suffix={<SearchOutlined style={{ cursor: 'pointer' }} onClick={onSearch} />}
        />
        <Button onClick={onSearch}>查询</Button>
      </div>
      <div className="ag-theme-alpine" style={{ flex: 1 }}>
        <AgGridReact
          ref={gridRef}
          columnDefs={columnDefs}
          rowModelType="infinite"
          datasource={datasource}
          cacheBlockSize={20}
          infiniteInitialRowCount={20}
          rowHeight={32}
          headerHeight={36}
          defaultColDef={{ sortable: false, resizable: true }}
        />
      </div>
    </div>
  )
}
