import { useEffect, useState } from 'react'
import {
  Modal, Form, Input, DatePicker, Button, Space, Table,
  Typography, Divider, InputNumber, message, Spin, Popconfirm,
} from 'antd'
import { PlusOutlined, DeleteOutlined } from '@ant-design/icons'
import dayjs from 'dayjs'
import { fljhApi, type SaveFljhLineRequest } from '@/api/fljh'

const { Title } = Typography

interface Props {
  open: boolean
  billNo: string | null
  onClose: () => void
  onSaved: () => void
}

interface LineRow extends SaveFljhLineRequest {
  _key: number
}

let keyCounter = 0
const nextKey = () => ++keyCounter

function emptyLine(): LineRow {
  return { _key: nextKey() }
}

export default function FljhEdit({ open, billNo, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [lines, setLines] = useState<LineRow[]>([emptyLine()])
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = billNo !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      fljhApi.nextNo().then(no => form.setFieldValue('计划号_display', no)).catch(() => {})
      setLines([emptyLine()])
      return
    }
    setLoading(true)
    fljhApi.get(billNo!).then(d => {
      form.setFieldsValue({
        计划号_display: d.计划号,
        订单号: d.订单号,
        日期: d.日期 ? dayjs(d.日期) : undefined,
        部门名称: d.部门名称,
        业务员名称: d.业务员名称,
        备注: d.备注,
      })
      setLines(d.lines.map(l => ({
        _key: nextKey(),
        序号: l.序号,
        供应商: l.供应商 ?? undefined,
        辅料大类: l.辅料大类 ?? undefined,
        产品编号: l.产品编号 ?? undefined,
        产品名称: l.产品名称 ?? undefined,
        产品规格: l.产品规格 ?? undefined,
        外型尺寸: l.外型尺寸 ?? undefined,
        颜色: l.颜色 ?? undefined,
        克重: l.克重 ?? undefined,
        预计完成时间: l.预计完成时间 ?? undefined,
        实际完成时间: l.实际完成时间 ?? undefined,
        件数: l.件数 ?? undefined,
        下单总数量: l.下单总数量 ?? undefined,
        数量单位: l.数量单位 ?? undefined,
        实际进仓数量: l.实际进仓数量 ?? undefined,
        实际出仓数量: l.实际出仓数量 ?? undefined,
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
        备注: values.备注,
        lines: lines.map(({ _key, ...rest }) => rest),
      }
      if (isEdit) {
        await fljhApi.update(billNo!, req)
        message.success('辅料计划已保存')
      } else {
        await fljhApi.create(req)
        message.success('辅料计划已创建')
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
    { title: '供应商', dataIndex: '供应商', width: 120,
      render: (_: any, r: LineRow) => <Input size="small" value={r.供应商 ?? undefined} onChange={e => updateLine(r._key, '供应商', e.target.value)} /> },
    { title: '辅料大类', dataIndex: '辅料大类', width: 90,
      render: (_: any, r: LineRow) => <Input size="small" value={r.辅料大类 ?? undefined} onChange={e => updateLine(r._key, '辅料大类', e.target.value)} /> },
    { title: '物料编码', dataIndex: '产品编号', width: 110,
      render: (_: any, r: LineRow) => <Input size="small" value={r.产品编号 ?? undefined} onChange={e => updateLine(r._key, '产品编号', e.target.value)} /> },
    { title: '物料名称', dataIndex: '产品名称', width: 130,
      render: (_: any, r: LineRow) => <Input size="small" value={r.产品名称 ?? undefined} onChange={e => updateLine(r._key, '产品名称', e.target.value)} /> },
    { title: '产品规格', dataIndex: '产品规格', width: 100,
      render: (_: any, r: LineRow) => <Input size="small" value={r.产品规格 ?? undefined} onChange={e => updateLine(r._key, '产品规格', e.target.value)} /> },
    { title: '外型尺寸', dataIndex: '外型尺寸', width: 90,
      render: (_: any, r: LineRow) => <Input size="small" value={r.外型尺寸 ?? undefined} onChange={e => updateLine(r._key, '外型尺寸', e.target.value)} /> },
    { title: '颜色', dataIndex: '颜色', width: 80,
      render: (_: any, r: LineRow) => <Input size="small" value={r.颜色 ?? undefined} onChange={e => updateLine(r._key, '颜色', e.target.value)} /> },
    { title: '克重', dataIndex: '克重', width: 70,
      render: (_: any, r: LineRow) => <Input size="small" value={r.克重 ?? undefined} onChange={e => updateLine(r._key, '克重', e.target.value)} /> },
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
    { title: '件数', dataIndex: '件数', width: 75,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.件数} min={0} precision={2} onChange={v => updateLine(r._key, '件数', v ?? undefined)} /> },
    { title: '下单总数量', dataIndex: '下单总数量', width: 90,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.下单总数量} min={0} precision={2} onChange={v => updateLine(r._key, '下单总数量', v ?? undefined)} /> },
    { title: '单位', dataIndex: '数量单位', width: 60,
      render: (_: any, r: LineRow) => <Input size="small" value={r.数量单位 ?? undefined} onChange={e => updateLine(r._key, '数量单位', e.target.value)} /> },
    { title: '实际进仓', dataIndex: '实际进仓数量', width: 80,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.实际进仓数量} min={0} precision={2} onChange={v => updateLine(r._key, '实际进仓数量', v ?? undefined)} /> },
    { title: '实际出仓', dataIndex: '实际出仓数量', width: 80,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.实际出仓数量} min={0} precision={2} onChange={v => updateLine(r._key, '实际出仓数量', v ?? undefined)} /> },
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
      title={isEdit ? `编辑辅料计划 ${billNo}` : '新建辅料计划'}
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
            <Form.Item name="备注" label="备注" style={{ gridColumn: 'span 3' }}>
              <Input />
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
            scroll={{ x: 1600 }}
            style={{ marginBottom: 16 }}
          />
        </Form>
      )}
    </Modal>
  )
}
