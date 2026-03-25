import { useEffect, useRef, useState } from 'react'
import { Select, Button, Space, message, Popconfirm, Input, Form, Modal } from 'antd'
import type { ColDef, GridApi } from 'ag-grid-community'
import { AgGridReact } from 'ag-grid-react'
import { fcodeApi, type FcodeItem } from '@/api/fcode'

const TYPES = [
  '产品名称', '克重', '处理', '付款方式', '价格条款',
  '包装方式', '产品款式', '产品类型', '产品规格', '仓库列表', '费用项目',
]

function EditModal({ open, item, type, onClose, onSaved }: {
  open: boolean; item: FcodeItem | null; type: string; onClose: () => void; onSaved: () => void
}) {
  const [form] = Form.useForm()
  const [saving, setSaving] = useState(false)

  useEffect(() => {
    if (open) form.setFieldsValue(item ?? { code: '', name: '', remark: '' })
  }, [open, item])

  async function handleSave() {
    const v = await form.validateFields()
    setSaving(true)
    try {
      if (item) {
        await fcodeApi.update(type, item.id, v)
      } else {
        await fcodeApi.create(type, v)
      }
      message.success('已保存')
      onSaved()
    } catch { message.error('保存失败') }
    finally { setSaving(false) }
  }

  return (
    <Modal open={open} onCancel={onClose} title={item ? '编辑' : '新增'}
      footer={<Space><Button onClick={onClose}>取消</Button><Button type="primary" loading={saving} onClick={handleSave}>保存</Button></Space>}
      destroyOnClose width={400}>
      <Form form={form} layout="vertical" size="small" style={{ marginTop: 16 }}>
        <Form.Item name="code" label="编码"><Input /></Form.Item>
        <Form.Item name="name" label="名称"><Input /></Form.Item>
        <Form.Item name="remark" label="备注"><Input /></Form.Item>
      </Form>
    </Modal>
  )
}

export default function FcodePage() {
  const [type, setType] = useState(TYPES[0])
  const [rows, setRows] = useState<FcodeItem[]>([])
  const [loading, setLoading] = useState(false)
  const [editOpen, setEditOpen] = useState(false)
  const [editItem, setEditItem] = useState<FcodeItem | null>(null)
  const gridRef = useRef<GridApi | null>(null)

  const colDefs: ColDef[] = [
    { field: 'id', headerName: 'ID', width: 70 },
    { field: 'code', headerName: '编码', width: 130 },
    { field: 'name', headerName: '名称', flex: 1, minWidth: 150 },
    { field: 'remark', headerName: '备注', width: 180 },
    {
      headerName: '操作', width: 120, sortable: false,
      cellRenderer: (p: any) => (
        <Space size="small">
          <Button size="small" type="link" onClick={() => { setEditItem(p.data); setEditOpen(true) }}>编辑</Button>
          <Popconfirm title="确认删除?" onConfirm={() => handleDelete(p.data.id)}>
            <Button size="small" type="link" danger>删除</Button>
          </Popconfirm>
        </Space>
      ),
    },
  ]

  async function load() {
    setLoading(true)
    try { setRows(await fcodeApi.list(type)) }
    catch { message.error('加载失败') }
    finally { setLoading(false) }
  }

  useEffect(() => { load() }, [type])

  async function handleDelete(id: number) {
    try { await fcodeApi.delete(type, id); await load() }
    catch { message.error('删除失败') }
  }

  return (
    <div style={{ display: 'flex', flexDirection: 'column', height: '100%', padding: 16 }}>
      <div style={{ display: 'flex', alignItems: 'center', gap: 12, marginBottom: 12 }}>
        <span style={{ fontWeight: 600, fontSize: 16 }}>基础代码库管理</span>
        <Select value={type} onChange={setType} style={{ width: 160 }}
          options={TYPES.map(t => ({ label: t, value: t }))} />
        <Button type="primary" onClick={() => { setEditItem(null); setEditOpen(true) }}>新增</Button>
        <Button onClick={load} loading={loading}>刷新</Button>
      </div>
      <div className="ag-theme-alpine" style={{ flex: 1 }}>
        <AgGridReact
          rowData={rows}
          columnDefs={colDefs}
          defaultColDef={{ resizable: true }}
          onGridReady={e => { gridRef.current = e.api }}
          loading={loading}
        />
      </div>
      <EditModal open={editOpen} item={editItem} type={type}
        onClose={() => setEditOpen(false)}
        onSaved={() => { setEditOpen(false); load() }} />
    </div>
  )
}
