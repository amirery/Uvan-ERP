import { useState } from 'react'
import { Modal, Form, Input, Button, Space, message, Spin } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { hxkApi } from '@/api/hxk'

function HxkEdit({ open, no, onClose, onSaved }: { open: boolean; no: string | null; onClose: () => void; onSaved: () => void }) {
  const [form] = Form.useForm()
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = no !== null

  const load = () => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      hxkApi.nextNo().then(n => form.setFieldValue('花型编号_display', n)).catch(() => {})
      return
    }
    setLoading(true)
    hxkApi.get(no!).then(d => form.setFieldsValue({ ...d, 花型编号_display: d.花型编号 }))
      .catch(() => message.error('加载失败'))
      .finally(() => setLoading(false))
  }

  async function handleSave() {
    const v = await form.validateFields()
    setSaving(true)
    try {
      const req = { 类型: v.类型, 花型中文名称: v.花型中文名称, 花型英文名称: v.花型英文名称,
        客户简称: v.客户简称, 花型类型: v.花型类型, 印花方式: v.印花方式,
        印花工厂: v.印花工厂, 经纬向: v.经纬向, 开版尺寸: v.开版尺寸,
        开版颜色: v.开版颜色, 是否开版: v.是否开版, 开版时间: v.开版时间 }
      isEdit ? await hxkApi.update(no!, req) : await hxkApi.create(req)
      message.success(isEdit ? '已保存' : '已创建')
      onSaved()
    } catch (e: any) {
      message.error(e.response?.data?.message ?? '保存失败')
    } finally { setSaving(false) }
  }

  return (
    <Modal open={open} onCancel={onClose} afterOpenChange={v => v && load()}
      title={isEdit ? `编辑花型 ${no}` : '新建花型'} width="min(860px, 96vw)"
      footer={<Space><Button onClick={onClose}>取消</Button><Button type="primary" loading={saving} onClick={handleSave}>保存</Button></Space>}
      destroyOnClose>
      {loading ? <div style={{ display: 'flex', justifyContent: 'center', padding: 60 }}><Spin size="large" /></div> : (
        <Form form={form} layout="vertical" size="small">
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="花型编号_display" label="花型编号"><Input disabled /></Form.Item>
            <Form.Item name="类型" label="类型"><Input /></Form.Item>
            <Form.Item name="花型类型" label="花型类型"><Input /></Form.Item>
            <Form.Item name="客户简称" label="客户简称"><Input /></Form.Item>
            <Form.Item name="花型中文名称" label="花型中文名称" style={{ gridColumn: 'span 2' }}><Input /></Form.Item>
            <Form.Item name="花型英文名称" label="花型英文名称" style={{ gridColumn: 'span 2' }}><Input /></Form.Item>
            <Form.Item name="印花方式" label="印花方式"><Input /></Form.Item>
            <Form.Item name="印花工厂" label="印花工厂"><Input /></Form.Item>
            <Form.Item name="经纬向" label="经纬向"><Input /></Form.Item>
            <Form.Item name="开版尺寸" label="开版尺寸"><Input /></Form.Item>
            <Form.Item name="开版颜色" label="开版颜色"><Input /></Form.Item>
            <Form.Item name="是否开版" label="是否开版"><Input /></Form.Item>
            <Form.Item name="开版时间" label="开版时间"><Input /></Form.Item>
          </div>
        </Form>
      )}
    </Modal>
  )
}

export default function HxkList() {
  const [editOpen, setEditOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs: ColDef[] = [
    { field: '花型编号', headerName: '花型编号', width: 120, pinned: 'left' },
    { field: '类型', headerName: '类型', width: 90 },
    { field: '花型中文名称', headerName: '花型中文名称', width: 160 },
    { field: '花型英文名称', headerName: '花型英文名称', width: 160 },
    { field: '客户简称', headerName: '客户简称', width: 110 },
    { field: '花型类型', headerName: '花型类型', width: 100 },
    { field: '印花方式', headerName: '印花方式', width: 100 },
    { field: '印花工厂', headerName: '印花工厂', width: 120 },
    { field: '经纬向', headerName: '经纬向', width: 80 },
    { field: '开版尺寸', headerName: '开版尺寸', width: 90 },
    { field: '开版颜色', headerName: '开版颜色', width: 90 },
    { field: '是否开版', headerName: '是否开版', width: 85 },
    { field: '开版时间', headerName: '开版时间', width: 100 },
  ]

  return (
    <>
      <BillListPage
        title="产品花型库"
        formName="花型"
        fetchData={params => hxkApi.list({ page: params.page, pageSize: params.pageSize, search: params.search as string })}
        columnDefs={colDefs}
        layoutKey={editOpen}
        rowIdField="花型编号"
        onNew={() => { setEditNo(null); setEditOpen(true) }}
        onEdit={row => { setEditNo(row.花型编号 as string); setEditOpen(true) }}
        onDelete={row => hxkApi.delete(row.花型编号 as string)}
      />
      <HxkEdit open={editOpen} no={editNo} onClose={() => setEditOpen(false)} onSaved={() => setEditOpen(false)} />
    </>
  )
}
