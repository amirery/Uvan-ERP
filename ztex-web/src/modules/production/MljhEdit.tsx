import { useEffect, useState } from 'react'
import {
  Modal, Form, Input, DatePicker, Button, Space, Table,
  Typography, Divider, InputNumber, message, Spin, Popconfirm,
} from 'antd'
import { PlusOutlined, DeleteOutlined } from '@ant-design/icons'
import dayjs from 'dayjs'
import { mljhApi, type SaveMljhLineRequest } from '@/api/mljh'

const { Title } = Typography

interface Props {
  open: boolean
  billNo: string | null
  onClose: () => void
  onSaved: () => void
}

interface LineRow extends SaveMljhLineRequest {
  _key: number
}

let keyCounter = 0
const nextKey = () => ++keyCounter

function emptyLine(): LineRow {
  return { _key: nextKey() }
}

export default function MljhEdit({ open, billNo, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [lines, setLines] = useState<LineRow[]>([emptyLine()])
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = billNo !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      mljhApi.nextNo().then(no => form.setFieldValue('计划号_display', no)).catch(() => {})
      setLines([emptyLine()])
      return
    }
    setLoading(true)
    mljhApi.get(billNo!).then(d => {
      form.setFieldsValue({
        计划号_display: d.计划号,
        订单号: d.订单号,
        日期: d.日期 ? dayjs(d.日期) : undefined,
        部门名称: d.部门名称,
        业务员名称: d.业务员名称,
      })
      setLines(d.lines.map(l => ({
        _key: nextKey(),
        序号: l.序号,
        工序: l.工序 ?? undefined,
        工厂简称: l.工厂简称 ?? undefined,
        产品编号: l.产品编号 ?? undefined,
        产品名称: l.产品名称 ?? undefined,
        产品规格: l.产品规格 ?? undefined,
        克重: l.克重 ?? undefined,
        门幅: l.门幅 ?? undefined,
        颜色: l.颜色 ?? undefined,
        预计完成时间: l.预计完成时间 ?? undefined,
        实际完成时间: l.实际完成时间 ?? undefined,
        计划用量: l.计划用量 ?? undefined,
        数量单位: l.数量单位 ?? undefined,
        坯布需用量: l.坯布需用量 ?? undefined,
        坯布实发: l.坯布实发 ?? undefined,
        产品数量: l.产品数量 ?? undefined,
        进仓数: l.进仓数 ?? undefined,
        出仓数: l.出仓数 ?? undefined,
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
      const fmt = (v: any) => v ? (v as dayjs.Dayjs).format('YYYY-MM-DD') : undefined
      const req = {
        订单号: values.订单号,
        日期: fmt(values.日期),
        部门名称: values.部门名称,
        业务员名称: values.业务员名称,
        lines: lines.map(({ _key, ...rest }) => rest),
      }
      if (isEdit) {
        await mljhApi.update(billNo!, req)
        message.success('面料计划已保存')
      } else {
        await mljhApi.create(req)
        message.success('面料计划已创建')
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
    { title: '工序', dataIndex: '工序', width: 80,
      render: (_: any, r: LineRow) => <Input size="small" value={r.工序 ?? undefined} onChange={e => updateLine(r._key, '工序', e.target.value)} /> },
    { title: '供应商', dataIndex: '工厂简称', width: 110,
      render: (_: any, r: LineRow) => <Input size="small" value={r.工厂简称 ?? undefined} onChange={e => updateLine(r._key, '工厂简称', e.target.value)} /> },
    { title: '物料编码', dataIndex: '产品编号', width: 110,
      render: (_: any, r: LineRow) => <Input size="small" value={r.产品编号 ?? undefined} onChange={e => updateLine(r._key, '产品编号', e.target.value)} /> },
    { title: '物料名称', dataIndex: '产品名称', width: 130,
      render: (_: any, r: LineRow) => <Input size="small" value={r.产品名称 ?? undefined} onChange={e => updateLine(r._key, '产品名称', e.target.value)} /> },
    { title: '产品规格', dataIndex: '产品规格', width: 100,
      render: (_: any, r: LineRow) => <Input size="small" value={r.产品规格 ?? undefined} onChange={e => updateLine(r._key, '产品规格', e.target.value)} /> },
    { title: '克重', dataIndex: '克重', width: 70,
      render: (_: any, r: LineRow) => <Input size="small" value={r.克重 ?? undefined} onChange={e => updateLine(r._key, '克重', e.target.value)} /> },
    { title: '门幅', dataIndex: '门幅', width: 70,
      render: (_: any, r: LineRow) => <Input size="small" value={r.门幅 ?? undefined} onChange={e => updateLine(r._key, '门幅', e.target.value)} /> },
    { title: '颜色', dataIndex: '颜色', width: 80,
      render: (_: any, r: LineRow) => <Input size="small" value={r.颜色 ?? undefined} onChange={e => updateLine(r._key, '颜色', e.target.value)} /> },
    { title: '预计完成', dataIndex: '预计完成时间', width: 115,
      render: (_: any, r: LineRow) => (
        <DatePicker size="small" style={{ width: '100%' }}
          value={r.预计完成时间 ? dayjs(r.预计完成时间) : null}
          onChange={v => updateLine(r._key, '预计完成时间', v ? v.format('YYYY-MM-DD') : undefined)} />
      ) },
    { title: '实际完成', dataIndex: '实际完成时间', width: 115,
      render: (_: any, r: LineRow) => (
        <DatePicker size="small" style={{ width: '100%' }}
          value={r.实际完成时间 ? dayjs(r.实际完成时间 as string) : null}
          onChange={v => updateLine(r._key, '实际完成时间', v ? v.format('YYYY-MM-DD') : undefined)} />
      ) },
    { title: '计划用量', dataIndex: '计划用量', width: 85,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.计划用量} min={0} precision={2} onChange={v => updateLine(r._key, '计划用量', v ?? undefined)} /> },
    { title: '单位', dataIndex: '数量单位', width: 60,
      render: (_: any, r: LineRow) => <Input size="small" value={r.数量单位 ?? undefined} onChange={e => updateLine(r._key, '数量单位', e.target.value)} /> },
    { title: '坯布需用量', dataIndex: '坯布需用量', width: 90,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.坯布需用量} min={0} precision={2} onChange={v => updateLine(r._key, '坯布需用量', v ?? undefined)} /> },
    { title: '坯布实发', dataIndex: '坯布实发', width: 80,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.坯布实发} min={0} precision={2} onChange={v => updateLine(r._key, '坯布实发', v ?? undefined)} /> },
    { title: '产品数量', dataIndex: '产品数量', width: 80,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.产品数量} min={0} precision={2} onChange={v => updateLine(r._key, '产品数量', v ?? undefined)} /> },
    { title: '进仓数', dataIndex: '进仓数', width: 75,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.进仓数} min={0} precision={2} onChange={v => updateLine(r._key, '进仓数', v ?? undefined)} /> },
    { title: '出仓数', dataIndex: '出仓数', width: 75,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.出仓数} min={0} precision={2} onChange={v => updateLine(r._key, '出仓数', v ?? undefined)} /> },
    { title: '备注', dataIndex: '备注', width: 110,
      render: (_: any, r: LineRow) => <Input size="small" value={r.备注 ?? undefined} onChange={e => updateLine(r._key, '备注', e.target.value)} /> },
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
      title={isEdit ? `编辑面料计划 ${billNo}` : '新建面料计划'}
      width="min(1400px, 96vw)"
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
            <Form.Item name="计划号_display" label="计划号">
              <Input disabled />
            </Form.Item>
            <Form.Item name="日期" label="计划日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="订单号" label="订单号">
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
            <Title level={5} style={{ margin: 0 }}>面料明细</Title>
            <Button size="small" icon={<PlusOutlined />} onClick={addLine}>添加行</Button>
          </div>
          <Table
            dataSource={lines}
            rowKey="_key"
            columns={lineColumns}
            pagination={false}
            size="small"
            scroll={{ x: 1600 }}
            style={{ marginBottom: 16 }}
          />
        </Form>
      )}
    </Modal>
  )
}
