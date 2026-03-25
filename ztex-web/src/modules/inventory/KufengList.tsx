import { useEffect, useState } from 'react'
import { Select } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { kufengApi } from '@/api/kufeng'

export default function KufengList() {
  const [warehouses, setWarehouses] = useState<string[]>([])
  const [filterWarehouse, setFilterWarehouse] = useState<string | undefined>()

  useEffect(() => {
    kufengApi.warehouses().then(setWarehouses).catch(() => {})
  }, [])

  const fmt2 = (p: any) => p.value != null ? p.value.toFixed(2) : ''
  const fmt0 = (p: any) => p.value != null ? p.value.toFixed(0) : ''

  const colDefs: ColDef[] = [
    { field: '仓库', headerName: '仓库', width: 100, pinned: 'left' },
    { field: '产品编号', headerName: '产品编号', width: 140 },
    { field: '产品名称', headerName: '产品名称', width: 160 },
    { field: '产品规格', headerName: '规格', width: 100 },
    { field: '颜色', headerName: '颜色', width: 80 },
    { field: '门幅', headerName: '门幅', width: 70 },
    { field: '工厂简称', headerName: '工厂', width: 90 },
    { field: '工序', headerName: '工序', width: 80 },
    { field: '期初数量', headerName: '期初数量', width: 90, valueFormatter: fmt2 },
    { field: '期初匹数', headerName: '期初匹数', width: 85, valueFormatter: fmt0 },
    { field: '期初金额', headerName: '期初金额', width: 95, valueFormatter: fmt2 },
    { field: '入库数量', headerName: '入库数量', width: 90, valueFormatter: fmt2 },
    { field: '入库匹数', headerName: '入库匹数', width: 85, valueFormatter: fmt0 },
    { field: '入库金额', headerName: '入库金额', width: 95, valueFormatter: fmt2 },
    { field: '出库数量', headerName: '出库数量', width: 90, valueFormatter: fmt2 },
    { field: '出库匹数', headerName: '出库匹数', width: 85, valueFormatter: fmt0 },
    { field: '出库金额', headerName: '出库金额', width: 95, valueFormatter: fmt2 },
    { field: '期末数量', headerName: '期末数量', width: 90, valueFormatter: fmt2 },
    { field: '期末匹数', headerName: '期末匹数', width: 85, valueFormatter: fmt0 },
    { field: '期末金额', headerName: '期末金额', width: 95, valueFormatter: fmt2 },
  ]

  const warehouseFilter = (
    <Select
      size="small"
      allowClear
      placeholder="选择仓库"
      style={{ width: 140 }}
      options={warehouses.map(w => ({ label: w, value: w }))}
      onChange={v => setFilterWarehouse(v)}
    />
  )

  return (
    <BillListPage
      title="库丰查询"
      formName="库丰查询"
      fetchData={params => kufengApi.list({
        page: params.page,
        pageSize: params.pageSize,
        search: params.search as string,
        仓库: filterWarehouse,
      })}
      columnDefs={colDefs}
      rowIdField="产品编号"
      extraFilters={warehouseFilter}
      filterKey={filterWarehouse}
    />
  )
}
