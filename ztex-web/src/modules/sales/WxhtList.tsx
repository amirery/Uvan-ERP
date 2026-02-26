import { useState, useRef } from 'react'
import { Button, Space, Input, Tag, Popconfirm, Typography, Select, message } from 'antd'
import { PlusOutlined, EditOutlined, DeleteOutlined, ReloadOutlined } from '@ant-design/icons'
import { AgGridReact } from 'ag-grid-react'
import type { ColDef, IGetRowsParams } from 'ag-grid-community'
import { wxhtApi, type ContractListItem } from '@/api/salesContracts'
import WxhtEdit from './WxhtEdit'

const { Title } = Typography

export default function WxhtList() {
  const gridRef = useRef<AgGridReact>(null)
  const [searchText, setSearchText] = useState('')
  const [filterCompleted, setFilterCompleted] = useState<boolean | undefined>()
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
      await wxhtApi.delete(no)
      message.success('合同已删除')
      refreshGrid()
    } catch {
      message.error('删除失败')
    }
  }

  const colDefs: ColDef<ContractListItem>[] = [
    { field: '合同号', headerName: '合同号', width: 130, pinned: 'left' },
    {
      field: '日期', headerName: '日期', width: 105,
      valueFormatter: p => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '客户简称', headerName: '客户简称', width: 120 },
    { field: '客户订单号', headerName: '客户订单号', width: 130 },
    { field: '外币币别', headerName: '币别', width: 65 },
    { field: '合计数量', headerName: '合计数量', width: 90, type: 'numericColumn' },
    {
      field: '合计金额', headerName: '合计金额', width: 105, type: 'numericColumn',
      valueFormatter: p => p.value != null ? p.value.toFixed(2) : '',
    },
    { field: '业务员名称', headerName: '业务员', width: 80 },
    {
      field: '签审状态', headerName: '签审', width: 80,
      cellRenderer: (p: any) => p.value
        ? <Tag color="processing">{p.value}</Tag>
        : null,
    },
    {
      field: '审批ok', headerName: '审批', width: 65,
      cellRenderer: (p: any) => (
        <Tag color={p.value ? 'success' : 'default'}>{p.value ? '通过' : '-'}</Tag>
      ),
    },
    {
      field: '完成', headerName: '完成', width: 65,
      cellRenderer: (p: any) => (
        <Tag color={p.value ? 'success' : 'default'}>{p.value ? '完成' : '-'}</Tag>
      ),
    },
    {
      headerName: '操作', width: 110, pinned: 'right', sortable: false,
      cellRenderer: (p: any) => {
        const c: ContractListItem = p.data
        if (!c) return null
        return (
          <Space size={4}>
            <Button size="small" icon={<EditOutlined />} onClick={() => openEdit(c.合同号)} />
            <Popconfirm
              title={`确认删除合同 "${c.合同号}"？`}
              onConfirm={() => handleDelete(c.合同号)}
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
        const result = await wxhtApi.list({
          page, pageSize: 20,
          search: searchText || undefined,
          completed: filterCompleted,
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
        <Title level={4} style={{ margin: 0 }}>外销合同</Title>
        <Space>
          <Input.Search
            placeholder="搜索合同号/客户简称/客户订单号"
            allowClear style={{ width: 260 }}
            onSearch={v => { setSearchText(v); setTimeout(refreshGrid, 0) }}
          />
          <Select
            placeholder="完成状态"
            allowClear style={{ width: 110 }}
            onChange={v => { setFilterCompleted(v); setTimeout(refreshGrid, 0) }}
          >
            <Select.Option value={false}>未完成</Select.Option>
            <Select.Option value={true}>已完成</Select.Option>
          </Select>
          <Button icon={<ReloadOutlined />} onClick={refreshGrid}>刷新</Button>
          <Button type="primary" icon={<PlusOutlined />} onClick={openCreate}>新建合同</Button>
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
          overlayNoRowsTemplate="<span>暂无外销合同</span>"
        />
      </div>

      <WxhtEdit
        open={drawerOpen}
        contractNo={editNo}
        onClose={() => setDrawerOpen(false)}
        onSaved={onSaved}
      />
    </div>
  )
}
