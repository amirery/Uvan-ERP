import { useEffect, useState } from 'react'
import {
  Drawer, Form, Input, DatePicker, Button, Space, Table,
  Typography, Divider, InputNumber, message, Spin, Popconfirm,
} from 'antd'
import { PlusOutlined, DeleteOutlined } from '@ant-design/icons'
import dayjs from 'dayjs'
import { qcApi, type SaveQcLineRequest } from '@/api/qc'

const { Title } = Typography

interface Props {
  open: boolean
  uuid: string | null
  onClose: () => void
  onSaved: () => void
}

interface LineRow extends SaveQcLineRequest {
  _key: number
}

let keyCounter = 0
const nextKey = () => ++keyCounter
const emptyLine = (): LineRow => ({ _key: nextKey() })

export default function QcEdit({ open, uuid, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [lines, setLines] = useState<LineRow[]>([emptyLine()])
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = uuid !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      setLines([emptyLine()])
      return
    }
    setLoading(true)
    qcApi.get(uuid!).then(d => {
      form.setFieldsValue({
        日期: d.日期 ? dayjs(d.日期) : undefined,
        检验员: d.检验员,
        订单号: d.订单号,
        半成品: d.半成品,
        部门名称: d.部门名称,
        业务员名称: d.业务员名称,
      })
      setLines(d.lines.map(l => ({
        _key: nextKey(),
        序号: l.序号,
        检验日期: l.检验日期 ?? undefined,
        订单号: l.订单号 ?? undefined,
        工序: l.工序 ?? undefined,
        产品名称: l.产品名称 ?? undefined,
        产品尺寸: l.产品尺寸 ?? undefined,
        订单数量: l.订单数量 ?? undefined,
        抽检数: l.抽检数 ?? undefined,
        次品数: l.次品数 ?? undefined,
        问题点: l.问题点 ?? undefined,
        备注: l.备注 ?? undefined,
      })))
    }).catch(() => message.error('加载数据失败'))
      .finally(() => setLoading(false))
  }, [open, uuid])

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
        检验员: values.检验员,
        订单号: values.订单号,
        半成品: values.半成品,
        部门名称: values.部门名称,
        业务员名称: values.业务员名称,
        lines: lines.map(({ _key, ...rest }) => rest),
      }
      if (isEdit) {
        await qcApi.update(uuid!, req)
        message.success('检验报告已保存')
      } else {
        await qcApi.create(req)
        message.success('检验报告已创建')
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
      render: (_: any, r: LineRow) => <Input size="small" value={r.序号 ?? undefined} onChange={e => updateLine(r._key, '序号', e.target.value)} /> },
    { title: '检验日期', dataIndex: '检验日期', width: 100,
      render: (_: any, r: LineRow) => <Input size="small" value={r.检验日期 ?? undefined} onChange={e => updateLine(r._key, '检验日期', e.target.value)} placeholder="YYYY-MM-DD" /> },
    { title: '订单号', dataIndex: '订单号', width: 110,
      render: (_: any, r: LineRow) => <Input size="small" value={r.订单号 ?? undefined} onChange={e => updateLine(r._key, '订单号', e.target.value)} /> },
    { title: '工序', dataIndex: '工序', width: 90,
      render: (_: any, r: LineRow) => <Input size="small" value={r.工序 ?? undefined} onChange={e => updateLine(r._key, '工序', e.target.value)} /> },
    { title: '产品名称', dataIndex: '产品名称', width: 120,
      render: (_: any, r: LineRow) => <Input size="small" value={r.产品名称 ?? undefined} onChange={e => updateLine(r._key, '产品名称', e.target.value)} /> },
    { title: '尺寸', dataIndex: '产品尺寸', width: 80,
      render: (_: any, r: LineRow) => <Input size="small" value={r.产品尺寸 ?? undefined} onChange={e => updateLine(r._key, '产品尺寸', e.target.value)} /> },
    { title: '订单数', dataIndex: '订单数量', width: 75,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.订单数量} min={0} precision={0} onChange={v => updateLine(r._key, '订单数量', v ?? undefined)} /> },
    { title: '抽检数', dataIndex: '抽检数', width: 75,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.抽检数} min={0} precision={0} onChange={v => updateLine(r._key, '抽检数', v ?? undefined)} /> },
    { title: '次品数', dataIndex: '次品数', width: 75,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.次品数} min={0} precision={0} onChange={v => updateLine(r._key, '次品数', v ?? undefined)} /> },
    { title: '问题点', dataIndex: '问题点', width: 130,
      render: (_: any, r: LineRow) => <Input size="small" value={r.问题点 ?? undefined} onChange={e => updateLine(r._key, '问题点', e.target.value)} /> },
    { title: '备注', dataIndex: '备注', width: 100,
      render: (_: any, r: LineRow) => <Input size="small" value={r.备注 ?? undefined} onChange={e => updateLine(r._key, '备注', e.target.value)} /> },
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
      title={isEdit ? '编辑半成品检验报告' : '新建半成品检验报告'}
      width="min(1050px, 96vw)"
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
          <Title level={5} style={{ marginTop: 0 }}>报告信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(3, 1fr)', gap: '0 16px' }}>
            <Form.Item name="日期" label="日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="订单号" label="订单号">
              <Input />
            </Form.Item>
            <Form.Item name="检验员" label="检验员">
              <Input />
            </Form.Item>
            <Form.Item name="半成品" label="半成品" style={{ gridColumn: 'span 2' }}>
              <Input />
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
            <Title level={5} style={{ margin: 0 }}>检验明细</Title>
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
