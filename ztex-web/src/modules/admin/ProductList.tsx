import { useState, useRef } from 'react';
import { Button, Space, Input, Typography } from 'antd';
import { ReloadOutlined } from '@ant-design/icons';
import { AgGridReact } from 'ag-grid-react';
import type { ColDef, IGetRowsParams } from 'ag-grid-community';
import { productApi, type ProductItem } from '@/api/products';

const { Title } = Typography;
export default function ProductList() {
  const gridRef = useRef<AgGridReact>(null);
  const [searchText, setSearchText] = useState('');

  function refreshGrid() {
    gridRef.current?.api?.refreshInfiniteCache();
  }

  const colDefs: ColDef<ProductItem>[] = [
    { field: 'productNo', headerName: '产品编号', width: 130, pinned: 'left' },
    { field: 'itemNo', headerName: '货号', width: 110 },
    { field: 'productName', headerName: '产品名称', flex: 1, minWidth: 160 },
    { field: 'chineseName', headerName: '中文名称', width: 150 },
    { field: 'spec', headerName: '规格', width: 120 },
    { field: 'unit', headerName: '单位', width: 70 },
    { field: 'category', headerName: '类别', width: 90 },
    { field: 'customerShortName', headerName: '客户简称', width: 100 },
  ];

  const datasource = {
    getRows: async (params: IGetRowsParams) => {
      const page = Math.floor(params.startRow / 20) + 1;
      try {
        const result = await productApi.list({
          page, pageSize: 20,
          search: searchText || undefined,
          category: undefined,
        });
        params.successCallback(result.items, result.total);
      } catch {
        params.failCallback();
      }
    },
  };

  return (
    <div style={{ height: '100%', display: 'flex', flexDirection: 'column', gap: 12 }}>
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
        <Title level={4} style={{ margin: 0 }}>产品档案</Title>
        <Space>
          <Input.Search
            placeholder="搜索产品编号/名称/货号"
            allowClear style={{ width: 240 }}
            onSearch={v => { setSearchText(v); setTimeout(refreshGrid, 0); }}
          />
          <Button icon={<ReloadOutlined />} onClick={refreshGrid}>刷新</Button>
        </Space>
      </div>

      <div className="ag-theme-alpine" style={{ flex: 1, minHeight: 400 }}>
        <AgGridReact
          ref={gridRef}
          columnDefs={colDefs}
          rowModelType="infinite"
          datasource={datasource}
          cacheBlockSize={20}
          maxBlocksInCache={10}
          rowHeight={36}
          headerHeight={38}
          defaultColDef={{ sortable: true, resizable: true }}
          overlayNoRowsTemplate="<span>暂无产品数据</span>"
        />
      </div>
    </div>
  );
}
