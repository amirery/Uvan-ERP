import { useEffect, useState } from 'react'
import {
  Modal, Form, Input, DatePicker, Button, Space, Table,
  Typography, Divider, InputNumber, message, Spin, Popconfirm,
} from 'antd'
import { PlusOutlined, DeleteOutlined } from '@ant-design/icons'
import dayjs from 'dayjs'
import { flcgApi, type SaveFlcgLineRequest } from '@/api/flcg'

const { Title } = Typography

interface Props {
  open: boolean
  billNo: string | null
  onClose: () => void
  onSaved: () => void
}

interface LineRow extends SaveFlcgLineRequest {
  _key: number
}

let keyCounter = 0
const nextKey = () => ++keyCounter

function emptyLine(): LineRow {
  return { _key: nextKey() }
}

export default function FlcgEdit({ open, billNo, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [lines, setLines] = useState<LineRow[]>([emptyLine()])
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = billNo !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      flcgApi.nextNo().then(no => form.setFieldValue('采购编号_display', no)).catch(() => {})
      setLines([emptyLine()])
      return
    }
    setLoading(true)
    flcgApi.get(billNo!).then(d => {
      form.setFieldsValue({
        采购编号_display: d.采购编号,
        订单号: d.订单号,
        日期: d.日期 ? dayjs(d.日期) : undefined,
        交货日期: d.交货日期 ? dayjs(d.交货日期) : undefined,
        送货地点: d.送货地点,
        工厂编号: d.工厂编号,
        工厂简称: d.工厂简称,
        生产单位: d.生产单位,
        联系人: d.联系人,
        联系电话: d.联系电话,
        下单人: d.下单人,
        审核人: d.审核人,
        部门名称: d.部门名称,
        业务员名称: d.业务员名称,
        本公司抬头: d.本公司抬头,
        备注: d.备注,
      })
      setLines(d.lines.map(l => ({
        _key: nextKey(),
        序号: l.序号,
        产品编号: l.产品编号 ?? undefined,
        产品名称: l.产品名称 ?? undefined,
        产品规格: l.产品规格 ?? undefined,
        数量: l.数量 ?? undefined,
        数量单位: l.数量单位 ?? undefined,
        单价: l.单价 ?? undefined,
        总金额: l.总金额 ?? undefined,
        质量要求: l.质量要求 ?? undefined,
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
        交货日期: fmt(values.交货日期),
        送货地点: values.送货地点,
        工厂编号: values.工厂编号,
        工厂简称: values.工厂简称,
        生产单位: values.生产单位,
        联系人: values.联系人,
        联系电话: values.联系电话,
        下单人: values.下单人,
        审核人: values.审核人,
        部门名称: values.部门名称,
        业务员名称: values.业务员名称,
        本公司抬头: values.本公司抬头,
        备注: values.备注,
        lines: lines.map(({ _key, ...rest }) => rest),
      }
      if (isEdit) {
        await flcgApi.update(billNo!, req)
        message.success('辅料采购合同已保存')
      } else {
        await flcgApi.create(req)
        message.success('辅料采购合同已创建')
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
    { title: '产品编号', dataIndex: '产品编号', width: 110,
      render: (_: any, r: LineRow) => <Input size="small" value={r.产品编号 ?? undefined} onChange={e => updateLine(r._key, '产品编号', e.target.value)} /> },
    { title: '产品名称', dataIndex: '产品名称', width: 140,
      render: (_: any, r: LineRow) => <Input size="small" value={r.产品名称 ?? undefined} onChange={e => updateLine(r._key, '产品名称', e.target.value)} /> },
    { title: '产品规格', dataIndex: '产品规格', width: 110,
      render: (_: any, r: LineRow) => <Input size="small" value={r.产品规格 ?? undefined} onChange={e => updateLine(r._key, '产品规格', e.target.value)} /> },
    { title: '数量', dataIndex: '数量', width: 80,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.数量} min={0} precision={2} onChange={v => updateLine(r._key, '数量', v ?? undefined)} /> },
    { title: '单位', dataIndex: '数量单位', width: 65,
      render: (_: any, r: LineRow) => <Input size="small" value={r.数量单位 ?? undefined} onChange={e => updateLine(r._key, '数量单位', e.target.value)} /> },
    { title: '单价', dataIndex: '单价', width: 85,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.单价} min={0} precision={4} onChange={v => updateLine(r._key, '单价', v ?? undefined)} /> },
    { title: '总金额', dataIndex: '总金额', width: 90,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.总金额} min={0} precision={2} onChange={v => updateLine(r._key, '总金额', v ?? undefined)} /> },
    { title: '质量要求', dataIndex: '质量要求', width: 150,
      render: (_: any, r: LineRow) => <Input size="small" value={r.质量要求 ?? undefined} onChange={e => updateLine(r._key, '质量要求', e.target.value)} /> },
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
      title={isEdit ? `编辑辅料采购合同 ${billNo}` : '新建辅料采购合同'}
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
            <Form.Item name="采购编号_display" label="采购编号">
              <Input disabled />
            </Form.Item>
            <Form.Item name="日期" label="日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="订单号" label="订单号">
              <Input />
            </Form.Item>
            <Form.Item name="交货日期" label="交货日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="工厂简称" label="供应商简称">
              <Input />
            </Form.Item>
            <Form.Item name="生产单位" label="生产单位">
              <Input />
            </Form.Item>
            <Form.Item name="联系人" label="联系人">
              <Input />
            </Form.Item>
            <Form.Item name="联系电话" label="联系电话">
              <Input />
            </Form.Item>
            <Form.Item name="送货地点" label="送货地点">
              <Input />
            </Form.Item>
            <Form.Item name="下单人" label="下单人">
              <Input />
            </Form.Item>
            <Form.Item name="业务员名称" label="业务员">
              <Input />
            </Form.Item>
            <Form.Item name="部门名称" label="部门">
              <Input />
            </Form.Item>
            <Form.Item name="本公司抬头" label="本公司抬头">
              <Input />
            </Form.Item>
            <Form.Item name="备注" label="备注" style={{ gridColumn: 'span 3' }}>
              <Input.TextArea rows={2} />
            </Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 8 }}>
            <Title level={5} style={{ margin: 0 }}>辅料明细</Title>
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
