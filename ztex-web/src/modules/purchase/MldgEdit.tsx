import { useEffect, useState } from 'react'
import {
  Modal, Form, Input, DatePicker, Button, Space, Table,
  Typography, Divider, InputNumber, message, Spin, Popconfirm,
} from 'antd'
import { PlusOutlined, DeleteOutlined } from '@ant-design/icons'
import dayjs from 'dayjs'
import { mldgApi, type SaveMldgLineRequest } from '@/api/mldg'

const { Title } = Typography

interface Props {
  open: boolean
  billNo: string | null
  onClose: () => void
  onSaved: () => void
}

interface LineRow extends SaveMldgLineRequest {
  _key: number
}

let keyCounter = 0
const nextKey = () => ++keyCounter

function emptyLine(): LineRow {
  return { _key: nextKey() }
}

export default function MldgEdit({ open, billNo, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [lines, setLines] = useState<LineRow[]>([emptyLine()])
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = billNo !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      mldgApi.nextNo().then(no => form.setFieldValue('合同号_display', no)).catch(() => {})
      setLines([emptyLine()])
      return
    }
    setLoading(true)
    mldgApi.get(billNo!).then(d => {
      form.setFieldsValue({
        合同号_display: d.合同号,
        订单号: d.订单号,
        日期: d.日期 ? dayjs(d.日期) : undefined,
        交货时间: d.交货时间,
        供方编号: d.供方编号,
        供方简称: d.供方简称,
        供方名称: d.供方名称,
        供方联系人: d.供方联系人,
        需方简称: d.需方简称,
        需方联系人: d.需方联系人,
        部门名称: d.部门名称,
        业务员名称: d.业务员名称,
        备注: d.备注,
      })
      setLines(d.lines.map(l => ({
        _key: nextKey(),
        序号: l.序号,
        名称: l.名称 ?? undefined,
        花型编号: l.花型编号 ?? undefined,
        门幅: l.门幅 ?? undefined,
        规格: l.规格 ?? undefined,
        数量: l.数量 ?? undefined,
        数量单位: l.数量单位 ?? undefined,
        单价: l.单价 ?? undefined,
        要求: l.要求 ?? undefined,
      })))
    }).catch(() => message.error('加载数据失败'))
      .finally(() => setLoading(false))
  }, [open, billNo])

  function updateLine(key: number, field: keyof LineRow, value: any) {
    setLines(prev => prev.map(l => l._key !== key ? l : { ...l, [field]: value }))
  }
  function addLine() { setLines(prev => [...prev, emptyLine()]) }
  function removeLine(key: number) { setLines(prev => prev.filter(l => l._key !== key)) }

  async function handleSave() {
    const values = await form.validateFields()
    setSaving(true)
    try {
      const fmt = (v: any) => v ? (v as dayjs.Dayjs).format('YYYY-MM-DD') : undefined
      const req = {
        订单号: values.订单号,
        日期: fmt(values.日期),
        交货时间: values.交货时间,
        备注: values.备注,
        供方编号: values.供方编号,
        供方简称: values.供方简称,
        供方名称: values.供方名称,
        供方联系人: values.供方联系人,
        需方简称: values.需方简称,
        需方联系人: values.需方联系人,
        部门名称: values.部门名称,
        业务员名称: values.业务员名称,
        lines: lines.map(({ _key, ...rest }) => rest),
      }
      if (isEdit) {
        await mldgApi.update(billNo!, req)
        message.success('面料采购合同已保存')
      } else {
        await mldgApi.create(req)
        message.success('面料采购合同已创建')
      }
      onSaved()
    } catch (e: any) {
      message.error(e.response?.data?.message ?? '保存失败')
    } finally {
      setSaving(false)
    }
  }

  const lineColumns = [
    { title: '序号', dataIndex: '序号', width: 52,
      render: (_: any, r: LineRow) => <Input size="small" value={r.序号} onChange={e => updateLine(r._key, '序号', e.target.value)} /> },
    { title: '名称', dataIndex: '名称', width: 140,
      render: (_: any, r: LineRow) => <Input size="small" value={r.名称 ?? undefined} onChange={e => updateLine(r._key, '名称', e.target.value)} /> },
    { title: '花型编号', dataIndex: '花型编号', width: 110,
      render: (_: any, r: LineRow) => <Input size="small" value={r.花型编号 ?? undefined} onChange={e => updateLine(r._key, '花型编号', e.target.value)} /> },
    { title: '门幅', dataIndex: '门幅', width: 80,
      render: (_: any, r: LineRow) => <Input size="small" value={r.门幅 ?? undefined} onChange={e => updateLine(r._key, '门幅', e.target.value)} /> },
    { title: '规格', dataIndex: '规格', width: 100,
      render: (_: any, r: LineRow) => <Input size="small" value={r.规格 ?? undefined} onChange={e => updateLine(r._key, '规格', e.target.value)} /> },
    { title: '数量', dataIndex: '数量', width: 80,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.数量} min={0} precision={2} onChange={v => updateLine(r._key, '数量', v ?? undefined)} /> },
    { title: '单位', dataIndex: '数量单位', width: 65,
      render: (_: any, r: LineRow) => <Input size="small" value={r.数量单位 ?? undefined} onChange={e => updateLine(r._key, '数量单位', e.target.value)} /> },
    { title: '单价', dataIndex: '单价', width: 85,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.单价} min={0} precision={4} onChange={v => updateLine(r._key, '单价', v ?? undefined)} /> },
    { title: '要求', dataIndex: '要求', width: 160,
      render: (_: any, r: LineRow) => <Input size="small" value={r.要求 ?? undefined} onChange={e => updateLine(r._key, '要求', e.target.value)} /> },
    { title: '', width: 40, fixed: 'right' as const,
      render: (_: any, r: LineRow) => (
        <Popconfirm title="删除此行？" onConfirm={() => removeLine(r._key)} okText="是" cancelText="否">
          <Button size="small" danger icon={<DeleteOutlined />} />
        </Popconfirm>
      ) },
  ]

  return (
    <Modal
      open={open}
      onCancel={onClose}
      title={isEdit ? `编辑面料采购合同 ${billNo}` : '新建面料采购合同'}
      width="min(1200px, 96vw)"
      footer={
        <Space>
          <Button onClick={onClose}>取消</Button>
          <Button type="primary" loading={saving} onClick={handleSave}>保存</Button>
        </Space>
      }
      destroyOnClose
    >
      {loading ? (
        <div style={{ display: 'flex', justifyContent: 'center', padding: 60 }}><Spin size="large" /></div>
      ) : (
        <Form form={form} layout="vertical" size="small">
          <Title level={5} style={{ marginTop: 0 }}>基本信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="合同号_display" label="合同号">
              <Input disabled />
            </Form.Item>
            <Form.Item name="日期" label="日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="订单号" label="订单号">
              <Input />
            </Form.Item>
            <Form.Item name="交货时间" label="交货时间">
              <Input />
            </Form.Item>
            <Form.Item name="供方简称" label="供方简称">
              <Input />
            </Form.Item>
            <Form.Item name="供方名称" label="供方名称">
              <Input />
            </Form.Item>
            <Form.Item name="供方联系人" label="供方联系人">
              <Input />
            </Form.Item>
            <Form.Item name="供方编号" label="供方编号">
              <Input />
            </Form.Item>
            <Form.Item name="需方简称" label="需方简称">
              <Input />
            </Form.Item>
            <Form.Item name="需方联系人" label="需方联系人">
              <Input />
            </Form.Item>
            <Form.Item name="业务员名称" label="业务员">
              <Input />
            </Form.Item>
            <Form.Item name="部门名称" label="部门">
              <Input />
            </Form.Item>
            <Form.Item name="备注" label="备注" style={{ gridColumn: 'span 4' }}>
              <Input.TextArea rows={2} />
            </Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 8 }}>
            <Title level={5} style={{ margin: 0 }}>面料明细</Title>
            <Button size="small" icon={<PlusOutlined />} onClick={addLine}>添加行</Button>
          </div>
          <Table
            dataSource={lines}
            rowKey="_key"
            columns={lineColumns}
            pagination={false}
            size="small"
            scroll={{ x: 900 }}
            style={{ marginBottom: 16 }}
          />
        </Form>
      )}
    </Modal>
  )
}
