import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { productApi, type ProductItem } from '@/api/products'

export default function ProductList() {
  const colDefs: ColDef<ProductItem>[] = [
    { field: 'productNo', headerName: '产品编号', width: 130, pinned: 'left' },
    { field: 'itemNo', headerName: '货号', width: 110 },
    { field: 'productName', headerName: '产品名称', flex: 1, minWidth: 160 },
    { field: 'chineseName', headerName: '中文名称', width: 150 },
    { field: 'spec', headerName: '规格', width: 120 },
    { field: 'unit', headerName: '单位', width: 70 },
    { field: 'category', headerName: '类别', width: 90 },
    { field: 'customerShortName', headerName: '客户简称', width: 100 },
  ]

  return (
    <BillListPage<ProductItem>
      title="产品档案"
      formName="产品档案"
      fetchData={params => productApi.list({
        page: params.page,
        pageSize: params.pageSize,
        search: params.search as string,
        category: undefined,
      })}
      columnDefs={colDefs}
      rowIdField="productNo"
    />
  )
}
