import { useEffect, useState } from 'react'
import {
  Drawer, Form, Input, DatePicker, Button, Space, Table,
  Typography, Divider, InputNumber, message, Spin, Popconfirm,
} from 'antd'
import { PlusOutlined, DeleteOutlined } from '@ant-design/icons'
import dayjs from 'dayjs'
import { ctdApi, type SaveCtdLineRequest } from '@/api/ctd'

const { Title } = Typography

interface Props {
  open: boolean
  billNo: string | null
  onClose: () => void
  onSaved: () => void
}

interface LineRow extends SaveCtdLineRequest {
  _key: number
}

let keyCounter = 0
const nextKey = () => ++keyCounter

function emptyLine(): LineRow {
  return { _key: nextKey() }
}

export default function CtdEdit({ open, billNo, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [lines, setLines] = useState<LineRow[]>([emptyLine()])
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = billNo !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      ctdApi.nextNo().then(no => form.setFieldValue('生产传递单号_display', no)).catch(() => {})
      setLines([emptyLine()])
      return
    }
    setLoading(true)
    ctdApi.get(billNo!).then(d => {
      form.setFieldsValue({
        生产传递单号_display: d.生产传递单号,
        日期: d.日期 ? dayjs(d.日期) : undefined,
        订单号: d.订单号,
        客户订单号: d.客户订单号,
        产品名称: d.产品名称,
        总数量: d.总数量,
        下单日期: d.下单日期 ? dayjs(d.下单日期) : undefined,
        交货日期: d.交货日期 ? dayjs(d.交货日期) : undefined,
        胚布日期: d.胚布日期 ? dayjs(d.胚布日期) : undefined,
        色胚日期: d.色胚日期 ? dayjs(d.色胚日期) : undefined,
        辅料日期: d.辅料日期 ? dayjs(d.辅料日期) : undefined,
        面料要求: d.面料要求,
        面布: d.面布,
        辅料明细: d.辅料明细,
        包装要求: d.包装要求,
        做工要求: d.做工要求,
        备注: d.备注,
        业务员名称: d.业务员名称,
        部门名称: d.部门名称,
        生产工厂: d.生产工厂,
      })
      setLines(d.lines.map(l => ({
        _key: nextKey(),
        序号: l.序号,
        产品编号: l.产品编号,
        产品名称: l.产品名称 ?? undefined,
        颜色: l.颜色 ?? undefined,
        产品规格: l.产品规格 ?? undefined,
        数量: l.数量 ?? undefined,
        数量单位: l.数量单位 ?? undefined,
        裁剪数: l.裁剪数 ?? undefined,
        缝纫数: l.缝纫数 ?? undefined,
        检验数: l.检验数 ?? undefined,
        包装数: l.包装数 ?? undefined,
        箱数: l.箱数 ?? undefined,
        装箱数量: l.装箱数量 ?? undefined,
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
        日期: fmt(values.日期),
        订单号: values.订单号,
        客户订单号: values.客户订单号,
        产品名称: values.产品名称,
        总数量: values.总数量,
        下单日期: fmt(values.下单日期),
        交货日期: fmt(values.交货日期),
        胚布日期: fmt(values.胚布日期),
        色胚日期: fmt(values.色胚日期),
        辅料日期: fmt(values.辅料日期),
        面料要求: values.面料要求,
        面布: values.面布,
        辅料明细: values.辅料明细,
        包装要求: values.包装要求,
        做工要求: values.做工要求,
        备注: values.备注,
        业务员名称: values.业务员名称,
        部门名称: values.部门名称,
        生产工厂: values.生产工厂,
        lines: lines.map(({ _key, ...rest }) => rest),
      }
      if (isEdit) {
        await ctdApi.update(billNo!, req)
        message.success('生产传递单已保存')
      } else {
        await ctdApi.create(req)
        message.success('生产传递单已创建')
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
    { title: '产品编号', dataIndex: '产品编号', width: 130,
      render: (_: any, r: LineRow) => <Input size="small" value={r.产品编号 ?? undefined} onChange={e => updateLine(r._key, '产品编号', e.target.value)} /> },
    { title: '产品名称', dataIndex: '产品名称', width: 140,
      render: (_: any, r: LineRow) => <Input size="small" value={r.产品名称 ?? undefined} onChange={e => updateLine(r._key, '产品名称', e.target.value)} /> },
    { title: '颜色', dataIndex: '颜色', width: 80,
      render: (_: any, r: LineRow) => <Input size="small" value={r.颜色 ?? undefined} onChange={e => updateLine(r._key, '颜色', e.target.value)} /> },
    { title: '规格', dataIndex: '产品规格', width: 100,
      render: (_: any, r: LineRow) => <Input size="small" value={r.产品规格 ?? undefined} onChange={e => updateLine(r._key, '产品规格', e.target.value)} /> },
    { title: '数量', dataIndex: '数量', width: 75,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.数量} min={0} precision={2} onChange={v => updateLine(r._key, '数量', v ?? undefined)} /> },
    { title: '裁剪数', dataIndex: '裁剪数', width: 75,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.裁剪数} min={0} precision={2} onChange={v => updateLine(r._key, '裁剪数', v ?? undefined)} /> },
    { title: '缝纫数', dataIndex: '缝纫数', width: 75,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.缝纫数} min={0} precision={2} onChange={v => updateLine(r._key, '缝纫数', v ?? undefined)} /> },
    { title: '检验数', dataIndex: '检验数', width: 75,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.检验数} min={0} precision={2} onChange={v => updateLine(r._key, '检验数', v ?? undefined)} /> },
    { title: '包装数', dataIndex: '包装数', width: 75,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.包装数} min={0} precision={2} onChange={v => updateLine(r._key, '包装数', v ?? undefined)} /> },
    { title: '箱数', dataIndex: '箱数', width: 65,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.箱数} min={0} onChange={v => updateLine(r._key, '箱数', v ?? undefined)} /> },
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
    <Drawer
      open={open}
      onClose={onClose}
      title={isEdit ? `编辑生产传递单 ${billNo}` : '新建生产传递单'}
      width="min(1200px, 96vw)"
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
          <Title level={5} style={{ marginTop: 0 }}>基本信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="生产传递单号_display" label="生产传递单号">
              <Input disabled />
            </Form.Item>
            <Form.Item name="日期" label="日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="订单号" label="订单号">
              <Input />
            </Form.Item>
            <Form.Item name="客户订单号" label="客户订单号">
              <Input />
            </Form.Item>
            <Form.Item name="产品名称" label="产品名称" style={{ gridColumn: 'span 2' }}>
              <Input />
            </Form.Item>
            <Form.Item name="总数量" label="总数量">
              <Input />
            </Form.Item>
            <Form.Item name="生产工厂" label="生产工厂">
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
          <Title level={5}>重要日期</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(5, 1fr)', gap: '0 16px' }}>
            <Form.Item name="下单日期" label="下单日期"><DatePicker style={{ width: '100%' }} /></Form.Item>
            <Form.Item name="交货日期" label="交货日期"><DatePicker style={{ width: '100%' }} /></Form.Item>
            <Form.Item name="胚布日期" label="胚布日期"><DatePicker style={{ width: '100%' }} /></Form.Item>
            <Form.Item name="色胚日期" label="色胚日期"><DatePicker style={{ width: '100%' }} /></Form.Item>
            <Form.Item name="辅料日期" label="辅料日期"><DatePicker style={{ width: '100%' }} /></Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <Title level={5}>工艺要求</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(2, 1fr)', gap: '0 16px' }}>
            <Form.Item name="面料要求" label="面料要求"><Input.TextArea rows={2} /></Form.Item>
            <Form.Item name="面布" label="面布"><Input.TextArea rows={2} /></Form.Item>
            <Form.Item name="辅料明细" label="辅料明细"><Input.TextArea rows={2} /></Form.Item>
            <Form.Item name="包装要求" label="包装要求"><Input.TextArea rows={2} /></Form.Item>
            <Form.Item name="做工要求" label="做工要求" style={{ gridColumn: 'span 2' }}><Input.TextArea rows={2} /></Form.Item>
            <Form.Item name="备注" label="备注" style={{ gridColumn: 'span 2' }}><Input.TextArea rows={2} /></Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 8 }}>
            <Title level={5} style={{ margin: 0 }}>生产明细</Title>
            <Button size="small" icon={<PlusOutlined />} onClick={addLine}>添加行</Button>
          </div>
          <Table
            dataSource={lines}
            rowKey="_key"
            columns={lineColumns}
            pagination={false}
            size="small"
            scroll={{ x: 1050 }}
            style={{ marginBottom: 16 }}
          />
        </Form>
      )}
    </Drawer>
  )
}
