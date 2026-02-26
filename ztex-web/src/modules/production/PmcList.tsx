import { useRef, useState } from 'react'
import { Button, Input, Modal, Form, DatePicker, InputNumber, message, Popconfirm } from 'antd'
import { PlusOutlined, SearchOutlined, EditOutlined, DeleteOutlined } from '@ant-design/icons'
import { AgGridReact } from 'ag-grid-react'
import type { IGetRowsParams } from 'ag-grid-community'
import dayjs from 'dayjs'
import { pmcApi, type PmcItem, type SavePmcRequest } from '@/api/pmc'

const PMC_TYPES = ['裁剪', '缝纫', '检验', '包装', '整烫', '其他']

export default function PmcList() {
  const gridRef = useRef<AgGridReact>(null)
  const [search, setSearch] = useState('')
  const searchRef = useRef('')
  const [modalOpen, setModalOpen] = useState(false)
  const [editItem, setEditItem] = useState<PmcItem | null>(null)
  const [form] = Form.useForm()
  const [saving, setSaving] = useState(false)

  const onSearch = () => {
    searchRef.current = search
    gridRef.current?.api?.refreshInfiniteCache()
  }

  const openNew = () => { setEditItem(null); form.resetFields(); setModalOpen(true) }
  const openEdit = (item: PmcItem) => {
    setEditItem(item)
    form.setFieldsValue({
      订单号: item.订单号,
      生产日期: item.生产日期 ? dayjs(item.生产日期) : undefined,
      类型: item.类型,
      生产数量: item.生产数量,
      填报人: item.填报人,
    })
    setModalOpen(true)
  }

  const handleDelete = async (id: number) => {
    try {
      await pmcApi.delete(id)
      message.success('已删除')
      gridRef.current?.api?.refreshInfiniteCache()
    } catch {
      message.error('删除失败')
    }
  }

  const handleSave = async () => {
    const values = await form.validateFields()
    setSaving(true)
    try {
      const req: SavePmcRequest = {
        订单号: values.订单号,
        生产日期: values.生产日期 ? (values.生产日期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        类型: values.类型,
        生产数量: values.生产数量,
        填报人: values.填报人,
      }
      if (editItem) {
        await pmcApi.update(editItem.id, req)
        message.success('已保存')
      } else {
        await pmcApi.create(req)
        message.success('已创建')
      }
      setModalOpen(false)
      gridRef.current?.api?.refreshInfiniteCache()
    } catch (e: any) {
      message.error(e.response?.data?.message ?? '保存失败')
    } finally {
      setSaving(false)
    }
  }

  const columnDefs = [
    { field: 'id', headerName: 'ID', width: 70 },
    { field: '订单号', headerName: '订单号', width: 140 },
    { field: '生产日期', headerName: '生产日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '' },
    { field: '类型', headerName: '类型', width: 90 },
    { field: '生产数量', headerName: '生产数量', width: 90,
      valueFormatter: (p: any) => p.value?.toFixed(2) ?? '' },
    { field: '填报人', headerName: '填报人', width: 90 },
    { field: '填报时间', headerName: '填报时间', width: 140,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 16).replace('T', ' ') : '' },
    { headerName: '操作', width: 120, pinned: 'right' as const, sortable: false,
      cellRenderer: (p: any) => p.data ? (
        <span style={{ display: 'flex', gap: 4 }}>
          <Button size="small" icon={<EditOutlined />} onClick={() => openEdit(p.data)} />
          <Popconfirm title="确定删除？" onConfirm={() => handleDelete(p.data.id)} okText="是" cancelText="否">
            <Button size="small" danger icon={<DeleteOutlined />} />
          </Popconfirm>
        </span>
      ) : null },
  ]

  const datasource = {
    getRows: async (params: IGetRowsParams) => {
      const page = Math.floor(params.startRow / 20) + 1
      try {
        const res = await pmcApi.list({ page, pageSize: 20, search: searchRef.current })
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
          placeholder="搜索订单号"
          value={search}
          onChange={e => setSearch(e.target.value)}
          onPressEnter={onSearch}
          style={{ width: 220 }}
          suffix={<SearchOutlined style={{ cursor: 'pointer' }} onClick={onSearch} />}
        />
        <Button type="primary" icon={<PlusOutlined />} onClick={openNew}>新建生产计划</Button>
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

      <Modal
        open={modalOpen}
        title={editItem ? '编辑生产计划' : '新建生产计划'}
        onCancel={() => setModalOpen(false)}
        onOk={handleSave}
        okText="保存"
        cancelText="取消"
        confirmLoading={saving}
        destroyOnClose
      >
        <Form form={form} layout="vertical" size="small" style={{ marginTop: 16 }}>
          <Form.Item name="订单号" label="订单号">
            <Input />
          </Form.Item>
          <Form.Item name="生产日期" label="生产日期">
            <DatePicker style={{ width: '100%' }} />
          </Form.Item>
          <Form.Item name="类型" label="工序类型">
            <Input placeholder={PMC_TYPES.join(' / ')} />
          </Form.Item>
          <Form.Item name="生产数量" label="生产数量">
            <InputNumber style={{ width: '100%' }} min={0} precision={2} />
          </Form.Item>
          <Form.Item name="填报人" label="填报人">
            <Input />
          </Form.Item>
        </Form>
      </Modal>
    </div>
  )
}
