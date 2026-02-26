import { useState, useRef } from 'react'
import { Button, Space, Input, Tag, Popconfirm, Typography, Select, message } from 'antd'
import { PlusOutlined, EditOutlined, DeleteOutlined, ReloadOutlined } from '@ant-design/icons'
import { AgGridReact } from 'ag-grid-react'
import type { ColDef, IGetRowsParams } from 'ag-grid-community'
import { cgjghtApi, type CgjghtListItem } from '@/api/cgjght'
import CgjghtEdit from './CgjghtEdit'

const { Title } = Typography

export default function CgjghtList() {
  const gridRef = useRef<AgGridReact>(null)
  const [searchText, setSearchText] = useState('')
  const [filterApproved, setFilterApproved] = useState<boolean | undefined>()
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
      await cgjghtApi.delete(no)
      message.success('合同已删除')
      refreshGrid()
    } catch {
      message.error('删除失败')
    }
  }

  const colDefs: ColDef<CgjghtListItem>[] = [
    { field: '合同编号', headerName: '合同编号', width: 130, pinned: 'left' },
    {
      field: '签订时间', headerName: '签订时间', width: 105,
      valueFormatter: p => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '客户简称', headerName: '客户简称', width: 120 },
    { field: '外销合同号', headerName: '外销合同号', width: 130 },
    { field: '币别', headerName: '币别', width: 65 },
    { field: '合计数量', headerName: '合计数量', width: 90, type: 'numericColumn' },
    {
      field: '合计金额', headerName: '合计金额', width: 105, type: 'numericColumn',
      valueFormatter: p => p.value != null ? p.value.toFixed(2) : '',
    },
    { field: '业务员名称', headerName: '业务员', width: 80 },
    {
      field: '审批ok', headerName: '审批', width: 70,
      cellRenderer: (p: any) => (
        <Tag color={p.value ? 'success' : 'default'}>{p.value ? '通过' : '-'}</Tag>
      ),
    },
    {
      headerName: '操作', width: 110, pinned: 'right', sortable: false,
      cellRenderer: (p: any) => {
        const c: CgjghtListItem = p.data
        if (!c) return null
        return (
          <Space size={4}>
            <Button size="small" icon={<EditOutlined />} onClick={() => openEdit(c.合同编号)} />
            <Popconfirm
              title={`确认删除合同 "${c.合同编号}"？`}
              onConfirm={() => handleDelete(c.合同编号)}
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
        const result = await cgjghtApi.list({
          page, pageSize: 20,
          search: searchText || undefined,
          approved: filterApproved,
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
        <Title level={4} style={{ margin: 0 }}>购销合同</Title>
        <Space>
          <Input.Search
            placeholder="搜索合同编号/客户简称/外销合同号"
            allowClear style={{ width: 280 }}
            onSearch={v => { setSearchText(v); setTimeout(refreshGrid, 0) }}
          />
          <Select
            placeholder="审批状态"
            allowClear style={{ width: 110 }}
            onChange={v => { setFilterApproved(v); setTimeout(refreshGrid, 0) }}
          >
            <Select.Option value={false}>未审批</Select.Option>
            <Select.Option value={true}>已审批</Select.Option>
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
          overlayNoRowsTemplate="<span>暂无购销合同</span>"
        />
      </div>

      <CgjghtEdit
        open={drawerOpen}
        contractNo={editNo}
        onClose={() => setDrawerOpen(false)}
        onSaved={onSaved}
      />
    </div>
  )
}
