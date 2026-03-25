import { useEffect, useState } from 'react'
import {
  Modal, Form, Input, DatePicker, Button, Space, Table,
  Typography, Divider, InputNumber, message, Spin, Popconfirm,
} from 'antd'
import { PlusOutlined, DeleteOutlined } from '@ant-design/icons'
import dayjs from 'dayjs'
import { cpjgApi, type SaveCpjgLineRequest } from '@/api/cpjg'

const { Title } = Typography

interface Props {
  open: boolean
  billNo: string | null
  onClose: () => void
  onSaved: () => void
}

interface LineRow extends SaveCpjgLineRequest {
  _key: number
}

let keyCounter = 0
const nextKey = () => ++keyCounter

function emptyLine(): LineRow {
  return { _key: nextKey() }
}

export default function CpjgEdit({ open, billNo, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [lines, setLines] = useState<LineRow[]>([emptyLine()])
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = billNo !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      cpjgApi.nextNo().then(no => form.setFieldValue('合同号_display', no)).catch(() => {})
      setLines([emptyLine()])
      return
    }
    setLoading(true)
    cpjgApi.get(billNo!).then(d => {
      form.setFieldsValue({
        合同号_display: d.合同号,
        订单号: d.订单号,
        日期: d.日期 ? dayjs(d.日期) : undefined,
        交货日期: d.交货日期 ? dayjs(d.交货日期) : undefined,
        品名简述: d.品名简述,
        签订地址: d.签订地址,
        供方编号: d.供方编号,
        供方简称: d.供方简称,
        供方名称: d.供方名称,
        供方代表人: d.供方代表人,
        供方电话: d.供方电话,
        需方简称: d.需方简称,
        需方名称: d.需方名称,
        需方代表人: d.需方代表人,
        部门名称: d.部门名称,
        业务员名称: d.业务员名称,
        制单员名称: d.制单员名称,
        合计数量: d.合计数量,
        合计金额: d.合计金额,
        损耗率: d.损耗率,
        备注: d.备注,
        合同条款: d.合同条款,
      })
      setLines(d.lines.map(l => ({
        _key: nextKey(),
        序号: l.序号,
        产品编号: l.产品编号 ?? undefined,
        产品名称: l.产品名称 ?? undefined,
        产品规格: l.产品规格 ?? undefined,
        颜色: l.颜色 ?? undefined,
        花型编号: l.花型编号 ?? undefined,
        外型尺寸: l.外型尺寸 ?? undefined,
        门幅: l.门幅 ?? undefined,
        克重: l.克重 ?? undefined,
        数量: l.数量 ?? undefined,
        数量单位: l.数量单位 ?? undefined,
        计价方式: l.计价方式 ?? undefined,
        含税单价: l.含税单价 ?? undefined,
        含税金额: l.含税金额 ?? undefined,
        坯布需用量: l.坯布需用量 ?? undefined,
        坯布数量: l.坯布数量 ?? undefined,
        入库数量: l.入库数量 ?? undefined,
        交货时间: l.交货时间 ?? undefined,
        工序: l.工序 ?? undefined,
        加工类型: l.加工类型 ?? undefined,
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
        交货日期: fmt(values.交货日期),
        品名简述: values.品名简述,
        签订地址: values.签订地址,
        合同条款: values.合同条款,
        供方编号: values.供方编号,
        供方简称: values.供方简称,
        供方名称: values.供方名称,
        供方代表人: values.供方代表人,
        供方电话: values.供方电话,
        需方简称: values.需方简称,
        需方名称: values.需方名称,
        需方代表人: values.需方代表人,
        部门名称: values.部门名称,
        业务员名称: values.业务员名称,
        制单员名称: values.制单员名称,
        合计数量: values.合计数量,
        合计金额: values.合计金额,
        损耗率: values.损耗率,
        备注: values.备注,
        lines: lines.map(({ _key, ...rest }) => rest),
      }
      if (isEdit) {
        await cpjgApi.update(billNo!, req)
        message.success('成品加工合同已保存')
      } else {
        await cpjgApi.create(req)
        message.success('成品加工合同已创建')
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
    { title: '产品名称', dataIndex: '产品名称', width: 130,
      render: (_: any, r: LineRow) => <Input size="small" value={r.产品名称 ?? undefined} onChange={e => updateLine(r._key, '产品名称', e.target.value)} /> },
    { title: '产品规格', dataIndex: '产品规格', width: 100,
      render: (_: any, r: LineRow) => <Input size="small" value={r.产品规格 ?? undefined} onChange={e => updateLine(r._key, '产品规格', e.target.value)} /> },
    { title: '颜色', dataIndex: '颜色', width: 75,
      render: (_: any, r: LineRow) => <Input size="small" value={r.颜色 ?? undefined} onChange={e => updateLine(r._key, '颜色', e.target.value)} /> },
    { title: '花型编号', dataIndex: '花型编号', width: 90,
      render: (_: any, r: LineRow) => <Input size="small" value={r.花型编号 ?? undefined} onChange={e => updateLine(r._key, '花型编号', e.target.value)} /> },
    { title: '数量', dataIndex: '数量', width: 80,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.数量} min={0} precision={2} onChange={v => updateLine(r._key, '数量', v ?? undefined)} /> },
    { title: '单位', dataIndex: '数量单位', width: 60,
      render: (_: any, r: LineRow) => <Input size="small" value={r.数量单位 ?? undefined} onChange={e => updateLine(r._key, '数量单位', e.target.value)} /> },
    { title: '含税单价', dataIndex: '含税单价', width: 90,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.含税单价} min={0} precision={4} onChange={v => updateLine(r._key, '含税单价', v ?? undefined)} /> },
    { title: '含税金额', dataIndex: '含税金额', width: 90,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.含税金额} min={0} precision={2} onChange={v => updateLine(r._key, '含税金额', v ?? undefined)} /> },
    { title: '工序', dataIndex: '工序', width: 80,
      render: (_: any, r: LineRow) => <Input size="small" value={r.工序 ?? undefined} onChange={e => updateLine(r._key, '工序', e.target.value)} /> },
    { title: '加工类型', dataIndex: '加工类型', width: 90,
      render: (_: any, r: LineRow) => <Input size="small" value={r.加工类型 ?? undefined} onChange={e => updateLine(r._key, '加工类型', e.target.value)} /> },
    { title: '交货时间', dataIndex: '交货时间', width: 100,
      render: (_: any, r: LineRow) => <Input size="small" value={r.交货时间 ?? undefined} onChange={e => updateLine(r._key, '交货时间', e.target.value)} /> },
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
      title={isEdit ? `编辑成品加工合同 ${billNo}` : '新建成品加工合同'}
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
            <Form.Item name="合同号_display" label="合同号"><Input disabled /></Form.Item>
            <Form.Item name="日期" label="日期"><DatePicker style={{ width: '100%' }} /></Form.Item>
            <Form.Item name="订单号" label="订单号"><Input /></Form.Item>
            <Form.Item name="交货日期" label="交货日期"><DatePicker style={{ width: '100%' }} /></Form.Item>
            <Form.Item name="品名简述" label="品名简述" style={{ gridColumn: 'span 2' }}><Input /></Form.Item>
            <Form.Item name="签订地址" label="签订地址" style={{ gridColumn: 'span 2' }}><Input /></Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <Title level={5}>供需方信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="供方简称" label="供方简称"><Input /></Form.Item>
            <Form.Item name="供方名称" label="供方名称"><Input /></Form.Item>
            <Form.Item name="供方代表人" label="供方代表人"><Input /></Form.Item>
            <Form.Item name="供方电话" label="供方电话"><Input /></Form.Item>
            <Form.Item name="需方简称" label="需方简称"><Input /></Form.Item>
            <Form.Item name="需方名称" label="需方名称"><Input /></Form.Item>
            <Form.Item name="需方代表人" label="需方代表人"><Input /></Form.Item>
            <Form.Item name="业务员名称" label="业务员"><Input /></Form.Item>
            <Form.Item name="部门名称" label="部门"><Input /></Form.Item>
            <Form.Item name="制单员名称" label="制单员"><Input /></Form.Item>
            <Form.Item name="合计数量" label="合计数量"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="合计金额" label="合计金额"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="损耗率" label="损耗率(%)"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="备注" label="备注" style={{ gridColumn: 'span 3' }}><Input /></Form.Item>
            <Form.Item name="合同条款" label="合同条款" style={{ gridColumn: 'span 4' }}><Input.TextArea rows={3} /></Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 8 }}>
            <Title level={5} style={{ margin: 0 }}>加工明细</Title>
            <Button size="small" icon={<PlusOutlined />} onClick={addLine}>添加行</Button>
          </div>
          <Table
            dataSource={lines}
            rowKey="_key"
            columns={lineColumns}
            pagination={false}
            size="small"
            scroll={{ x: 1200 }}
            style={{ marginBottom: 16 }}
          />
        </Form>
      )}
    </Modal>
  )
}
