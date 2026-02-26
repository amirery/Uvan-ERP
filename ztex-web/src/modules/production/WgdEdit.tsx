import { useEffect, useState } from 'react'
import {
  Drawer, Form, Input, DatePicker, Button, Space, Table,
  Typography, Divider, InputNumber, message, Spin, Popconfirm,
} from 'antd'
import { PlusOutlined, DeleteOutlined } from '@ant-design/icons'
import dayjs from 'dayjs'
import { wgdApi, type SaveWgdLineRequest } from '@/api/wgd'

const { Title } = Typography

interface Props {
  open: boolean
  billNo: string | null
  onClose: () => void
  onSaved: () => void
}

interface LineRow extends SaveWgdLineRequest {
  _key: number
}

let keyCounter = 0
const nextKey = () => ++keyCounter

function emptyLine(): LineRow {
  return { _key: nextKey() }
}

export default function WgdEdit({ open, billNo, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [lines, setLines] = useState<LineRow[]>([emptyLine()])
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = billNo !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      wgdApi.nextNo().then(no => form.setFieldValue('完工单号_display', no)).catch(() => {})
      setLines([emptyLine()])
      return
    }
    setLoading(true)
    wgdApi.get(billNo!).then(d => {
      form.setFieldsValue({
        完工单号_display: d.完工单号,
        日期: d.日期 ? dayjs(d.日期) : undefined,
        业务员名称: d.业务员名称,
        部门名称: d.部门名称,
      })
      setLines(d.lines.map(l => ({
        _key: nextKey(),
        序号: l.序号,
        工序: l.工序 ?? undefined,
        订单号: l.订单号 ?? undefined,
        产品名称: l.产品名称 ?? undefined,
        产品规格: l.产品规格 ?? undefined,
        花型中文名称: l.花型中文名称 ?? undefined,
        完工部门: l.完工部门 ?? undefined,
        完工人员: l.完工人员 ?? undefined,
        完工数量: l.完工数量 ?? undefined,
        数量单位: l.数量单位 ?? undefined,
        工价: l.工价 ?? undefined,
        金额: l.金额 ?? undefined,
        备注: l.备注 ?? undefined,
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
      const req = {
        日期: values.日期 ? (values.日期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        业务员名称: values.业务员名称,
        部门名称: values.部门名称,
        lines: lines.map(({ _key, ...rest }) => rest),
      }
      if (isEdit) {
        await wgdApi.update(billNo!, req)
        message.success('完工单已保存')
      } else {
        await wgdApi.create(req)
        message.success('完工单已创建')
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
    { title: '工序', dataIndex: '工序', width: 90,
      render: (_: any, r: LineRow) => <Input size="small" value={r.工序 ?? undefined} onChange={e => updateLine(r._key, '工序', e.target.value)} /> },
    { title: '订单号', dataIndex: '订单号', width: 120,
      render: (_: any, r: LineRow) => <Input size="small" value={r.订单号 ?? undefined} onChange={e => updateLine(r._key, '订单号', e.target.value)} /> },
    { title: '产品名称', dataIndex: '产品名称', width: 140,
      render: (_: any, r: LineRow) => <Input size="small" value={r.产品名称 ?? undefined} onChange={e => updateLine(r._key, '产品名称', e.target.value)} /> },
    { title: '规格', dataIndex: '产品规格', width: 100,
      render: (_: any, r: LineRow) => <Input size="small" value={r.产品规格 ?? undefined} onChange={e => updateLine(r._key, '产品规格', e.target.value)} /> },
    { title: '完工部门', dataIndex: '完工部门', width: 100,
      render: (_: any, r: LineRow) => <Input size="small" value={r.完工部门 ?? undefined} onChange={e => updateLine(r._key, '完工部门', e.target.value)} /> },
    { title: '完工人员', dataIndex: '完工人员', width: 90,
      render: (_: any, r: LineRow) => <Input size="small" value={r.完工人员 ?? undefined} onChange={e => updateLine(r._key, '完工人员', e.target.value)} /> },
    { title: '完工数量', dataIndex: '完工数量', width: 85,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.完工数量} min={0} precision={2} onChange={v => updateLine(r._key, '完工数量', v ?? undefined)} /> },
    { title: '单位', dataIndex: '数量单位', width: 60,
      render: (_: any, r: LineRow) => <Input size="small" value={r.数量单位 ?? undefined} onChange={e => updateLine(r._key, '数量单位', e.target.value)} /> },
    { title: '工价', dataIndex: '工价', width: 80,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.工价} min={0} precision={4} onChange={v => updateLine(r._key, '工价', v ?? undefined)} /> },
    { title: '金额', dataIndex: '金额', width: 85,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.金额} min={0} precision={2} onChange={v => updateLine(r._key, '金额', v ?? undefined)} /> },
    { title: '', width: 40, fixed: 'right' as const,
      render: (_: any, r: LineRow) => (
        <Popconfirm title="删除此行？" onConfirm={() => removeLine(r._key)} okText="是" cancelText="否">
          <Button size="small" danger icon={<DeleteOutlined />} />
        </Popconfirm>
      ) },
  ]

  return (
    <Drawer
      open={open}
      onClose={onClose}
      title={isEdit ? `编辑完工单 ${billNo}` : '新建完工单'}
      width="min(1100px, 96vw)"
      extra={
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
          <Title level={5} style={{ marginTop: 0 }}>完工单信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="完工单号_display" label="完工单号">
              <Input disabled />
            </Form.Item>
            <Form.Item name="日期" label="日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="业务员名称" label="业务员">
              <Input />
            </Form.Item>
            <Form.Item name="部门名称" label="部门">
              <Input />
            </Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 8 }}>
            <Title level={5} style={{ margin: 0 }}>完工明细</Title>
            <Button size="small" icon={<PlusOutlined />} onClick={addLine}>添加行</Button>
          </div>
          <Table
            dataSource={lines}
            rowKey="_key"
            columns={lineColumns}
            pagination={false}
            size="small"
            scroll={{ x: 1000 }}
            style={{ marginBottom: 16 }}
          />
        </Form>
      )}
    </Drawer>
  )
}
