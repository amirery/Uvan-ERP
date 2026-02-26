import { useState, useRef } from 'react'
import { Button, Space, Input, Tag, Popconfirm, Typography, Select, message } from 'antd'
import { PlusOutlined, EditOutlined, DeleteOutlined, ReloadOutlined } from '@ant-design/icons'
import { AgGridReact } from 'ag-grid-react'
import type { ColDef, IGetRowsParams } from 'ag-grid-community'
import { payreqApi, type PayreqListItem } from '@/api/payreq'
import PayreqEdit from './PayreqEdit'

const { Title } = Typography

export default function PayreqList() {
  const gridRef = useRef<AgGridReact>(null)
  const [searchText, setSearchText] = useState('')
  const [filterPaid, setFilterPaid] = useState<boolean | undefined>()
  const [drawerOpen, setDrawerOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  function refreshGrid() {
    gridRef.current?.api?.refreshInfiniteCache()
  }

  function openCreate() {
    setEditNo(null)
    setDrawerOpen(true)
  }

  function openEdit(no: string) {
    setEditNo(no)
    setDrawerOpen(true)
  }

  function onSaved() {
    setDrawerOpen(false)
    refreshGrid()
  }

  async function handleDelete(no: string) {
    try {
      await payreqApi.delete(no)
      message.success('申请单已删除')
      refreshGrid()
    } catch {
      message.error('删除失败')
    }
  }

  const colDefs: ColDef<PayreqListItem>[] = [
    { field: '申请单号', headerName: '申请单号', width: 130, pinned: 'left' },
    {
      field: '日期', headerName: '日期', width: 105,
      valueFormatter: p => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '款项内容', headerName: '款项内容', width: 180 },
    { field: '收款单位', headerName: '收款单位', width: 150 },
    { field: '币别', headerName: '币别', width: 65 },
    {
      field: '金额', headerName: '金额', width: 110, type: 'numericColumn',
      valueFormatter: p => p.value != null ? p.value.toFixed(2) : '',
    },
    { field: '申请人', headerName: '申请人', width: 80 },
    {
      field: '签审状态', headerName: '签审', width: 80,
      cellRenderer: (p: any) => p.value
        ? <Tag color="processing">{p.value}</Tag>
        : null,
    },
    {
      field: '是否已付', headerName: '付款', width: 70,
      cellRenderer: (p: any) => (
        <Tag color={p.value ? 'success' : 'default'}>{p.value ? '已付' : '未付'}</Tag>
      ),
    },
    {
      headerName: '操作', width: 110, pinned: 'right', sortable: false,
      cellRenderer: (p: any) => {
        const c: PayreqListItem = p.data
        if (!c) return null
        return (
          <Space size={4}>
            <Button size="small" icon={<EditOutlined />} onClick={() => openEdit(c.申请单号)} />
            <Popconfirm
              title={`确认删除申请单 "${c.申请单号}"？`}
              onConfirm={() => handleDelete(c.申请单号)}
              okText="确认" cancelText="取消"
            >
              <Button size="small" danger icon={<DeleteOutlined />} />
            </Popconfirm>
          </Space>
        )
      },
    },
  ]

  const datasource = {
    getRows: async (params: IGetRowsParams) => {
      const page = Math.floor(params.startRow / 20) + 1
      try {
        const result = await payreqApi.list({
          page, pageSize: 20,
          search: searchText || undefined,
          paid: filterPaid,
        })
        params.successCallback(result.items, result.total)
      } catch {
        params.failCallback()
      }
    },
  }

  return (
    <div style={{ height: '100%', display: 'flex', flexDirection: 'column', gap: 12 }}>
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
        <Title level={4} style={{ margin: 0 }}>付款申请</Title>
        <Space>
          <Input.Search
            placeholder="搜索申请单号/收款单位/款项内容/申请人"
            allowClear style={{ width: 300 }}
            onSearch={v => { setSearchText(v); setTimeout(refreshGrid, 0) }}
          />
          <Select
            placeholder="付款状态"
            allowClear style={{ width: 110 }}
            onChange={v => { setFilterPaid(v); setTimeout(refreshGrid, 0) }}
          >
            <Select.Option value={false}>未付款</Select.Option>
            <Select.Option value={true}>已付款</Select.Option>
          </Select>
          <Button icon={<ReloadOutlined />} onClick={refreshGrid}>刷新</Button>
          <Button type="primary" icon={<PlusOutlined />} onClick={openCreate}>新建申请单</Button>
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
          defaultColDef={{ sortable: false, resizable: true }}
          overlayNoRowsTemplate="<span>暂无付款申请单</span>"
        />
      </div>

      <PayreqEdit
        open={drawerOpen}
        billNo={editNo}
        onClose={() => setDrawerOpen(false)}
        onSaved={onSaved}
      />
    </div>
  )
}
