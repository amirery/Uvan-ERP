import { useEffect, useRef, useState } from 'react'
import {
  Modal, Form, Input, DatePicker, Select, Button, Space, Table,
  Typography, Divider, InputNumber, message, Spin, Popconfirm,
} from 'antd'
import { PlusOutlined, DeleteOutlined } from '@ant-design/icons'
import dayjs from 'dayjs'
import { fhjhApi, type SaveFhjhLineRequest } from '@/api/fhjh'

const { Title } = Typography
const { Option } = Select

interface Props {
  open: boolean
  billNo: string | null
  onClose: () => void
  onSaved: () => void
}

interface LineRow extends SaveFhjhLineRequest {
  _key: number
}

let keyCounter = 0
const nextKey = () => ++keyCounter
const emptyLine = (): LineRow => ({ _key: nextKey() })

export default function FhjhEdit({ open, billNo, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [lines, setLines] = useState<LineRow[]>([emptyLine()])
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = billNo !== null
  const [dragOffset, setDragOffset] = useState({ x: 0, y: 0 })
  const draggingRef = useRef(false)
  const startMouseRef = useRef({ x: 0, y: 0 })
  const startOffsetRef = useRef({ x: 0, y: 0 })
  const modalWrapRef = useRef<HTMLDivElement | null>(null)
  const boundsRef = useRef({ minX: -Infinity, maxX: Infinity, minY: -Infinity, maxY: Infinity })

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      fhjhApi.nextNo().then(no => form.setFieldValue('计划号_display', no)).catch(() => {})
      setLines([emptyLine()])
      return
    }
    setLoading(true)
    fhjhApi.get(billNo!).then(d => {
      form.setFieldsValue({
        计划号_display: d.计划号,
        日期: d.日期 ? dayjs(d.日期) : undefined,
        发货日期: d.发货日期 ? dayjs(d.发货日期) : undefined,
        销售类型: d.销售类型,
        订单号: d.订单号,
        买方简称: d.买方简称,
        买方名称: d.买方名称,
        发票号: d.发票号,
        所属公司: d.所属公司,
        业务员: d.业务员,
        制单员名称: d.制单员名称,
        备注: d.备注,
      })
      setLines(d.lines.map(l => ({
        _key: nextKey(),
        序号: l.序号 ?? undefined,
        订单号: l.订单号 ?? undefined,
        产品编号: l.产品编号 ?? undefined,
        产品名称: l.产品名称 ?? undefined,
        产品规格: l.产品规格 ?? undefined,
        颜色: l.颜色 ?? undefined,
        数量单位: l.数量单位 ?? undefined,
        数量: l.数量 ?? undefined,
        单价: l.单价 ?? undefined,
        金额: l.金额 ?? undefined,
        箱数: l.箱数 ?? undefined,
        备注: l.备注 ?? undefined,
      })))
    }).catch(() => message.error('加载数据失败'))
      .finally(() => setLoading(false))
  }, [open, billNo])

  useEffect(() => {
    if (open) {
      setDragOffset({ x: 0, y: 0 })
      draggingRef.current = false
    }
  }, [open])

  useEffect(() => {
    const onMove = (e: MouseEvent) => {
      if (!draggingRef.current) return
      const dx = e.clientX - startMouseRef.current.x
      const dy = e.clientY - startMouseRef.current.y
      const nextX = startOffsetRef.current.x + dx
      const nextY = startOffsetRef.current.y + dy
      setDragOffset({
        x: Math.min(boundsRef.current.maxX, Math.max(boundsRef.current.minX, nextX)),
        y: Math.min(boundsRef.current.maxY, Math.max(boundsRef.current.minY, nextY)),
      })
    }
    const onUp = () => { draggingRef.current = false }
    window.addEventListener('mousemove', onMove)
    window.addEventListener('mouseup', onUp)
    return () => {
      window.removeEventListener('mousemove', onMove)
      window.removeEventListener('mouseup', onUp)
    }
  }, [])

  function startDrag(e: any) {
    if (e.button !== 0) return
    const rect = modalWrapRef.current?.getBoundingClientRect()
    if (rect) {
      const padding = 16
      boundsRef.current = {
        minX: padding - rect.left,
        maxX: window.innerWidth - padding - rect.right,
        minY: padding - rect.top,
        maxY: window.innerHeight - padding - rect.bottom,
      }
    }
    draggingRef.current = true
    startMouseRef.current = { x: e.clientX, y: e.clientY }
    startOffsetRef.current = { ...dragOffset }
  }

  function updateLine(key: number, field: keyof LineRow, value: any) {
    setLines(prev => prev.map(l => {
      if (l._key !== key) return l
      const updated = { ...l, [field]: value }
      if (field === '数量' || field === '单价') {
        const qty = field === '数量' ? value : l.数量
        const price = field === '单价' ? value : l.单价
        if (qty != null && price != null) {
          updated.金额 = parseFloat((qty * price).toFixed(4))
        }
      }
      return updated
    }))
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
        销售类型: values.销售类型,
        发票号: values.发票号,
        发货日期: fmt(values.发货日期),
        订单号: values.订单号,
        所属公司: values.所属公司,
        买方简称: values.买方简称,
        买方名称: values.买方名称,
        商品描述: values.商品描述,
        币别: values.币别,
        业务员: values.业务员,
        制单员名称: values.制单员名称,
        备注: values.备注,
        lines: lines.map(({ _key, ...rest }) => rest),
      }
      if (isEdit) {
        await fhjhApi.update(billNo!, req)
        message.success('发货计划已保存')
      } else {
        await fhjhApi.create(req)
        message.success('发货计划已创建')
      }
      onSaved()
    } catch (e: any) {
      message.error(e.response?.data?.message ?? '保存失败')
    } finally {
      setSaving(false)
    }
  }

  const totalQty = lines.reduce((s, l) => s + (l.数量 ?? 0), 0)
  const totalAmt = lines.reduce((s, l) => s + (l.金额 ?? 0), 0)

  const lineColumns = [
    {
      title: '序号', dataIndex: '序号', width: 52,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.序号}
          onChange={e => updateLine(r._key, '序号', e.target.value)} />
      ),
    },
    {
      title: '订单号', dataIndex: '订单号', width: 120,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.订单号}
          onChange={e => updateLine(r._key, '订单号', e.target.value)} />
      ),
    },
    {
      title: '产品编号', dataIndex: '产品编号', width: 110,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.产品编号}
          onChange={e => updateLine(r._key, '产品编号', e.target.value)} />
      ),
    },
    {
      title: '产品名称', dataIndex: '产品名称', width: 140,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.产品名称}
          onChange={e => updateLine(r._key, '产品名称', e.target.value)} />
      ),
    },
    {
      title: '规格', dataIndex: '产品规格', width: 100,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.产品规格}
          onChange={e => updateLine(r._key, '产品规格', e.target.value)} />
      ),
    },
    {
      title: '颜色', dataIndex: '颜色', width: 75,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.颜色}
          onChange={e => updateLine(r._key, '颜色', e.target.value)} />
      ),
    },
    {
      title: '数量单位', dataIndex: '数量单位', width: 70,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.数量单位}
          onChange={e => updateLine(r._key, '数量单位', e.target.value)} />
      ),
    },
    {
      title: '数量', dataIndex: '数量', width: 80,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.数量} min={0} precision={2}
          onChange={v => updateLine(r._key, '数量', v ?? undefined)} />
      ),
    },
    {
      title: '单价', dataIndex: '单价', width: 85,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.单价} min={0} precision={4}
          onChange={v => updateLine(r._key, '单价', v ?? undefined)} />
      ),
    },
    {
      title: '金额', dataIndex: '金额', width: 90,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.金额} min={0} precision={2}
          onChange={v => updateLine(r._key, '金额', v ?? undefined)} />
      ),
    },
    {
      title: '箱数', dataIndex: '箱数', width: 70,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.箱数} min={0} precision={0}
          onChange={v => updateLine(r._key, '箱数', v ?? undefined)} />
      ),
    },
    {
      title: '备注', dataIndex: '备注', width: 110,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.备注}
          onChange={e => updateLine(r._key, '备注', e.target.value)} />
      ),
    },
    {
      title: '', width: 40, fixed: 'right' as const,
      render: (_: any, r: LineRow) => (
        <Popconfirm title="删除此行？" onConfirm={() => removeLine(r._key)} okText="是" cancelText="否">
          <Button size="small" danger icon={<DeleteOutlined />} />
        </Popconfirm>
      ),
    },
  ]

  return (
    <Modal
      open={open}
      onCancel={onClose}
      title={
        <div onMouseDown={startDrag} style={{ cursor: 'move', userSelect: 'none' }}>
          {isEdit ? `编辑发货计划 ${billNo}` : '新建发货计划'}
        </div>
      }
      width={920}
      modalRender={modal => (
        <div ref={modalWrapRef} style={{ transform: `translate(${dragOffset.x}px, ${dragOffset.y}px)` }}>
          {modal}
        </div>
      )}
      footer={
        <Space>
          <Button onClick={onClose}>取消</Button>
          <Button type="primary" loading={saving} onClick={handleSave}>保存</Button>
        </Space>
      }
      destroyOnClose
    >
      {loading ? (
        <div style={{ display: 'flex', justifyContent: 'center', padding: 60 }}>
          <Spin size="large" />
        </div>
      ) : (
        <Form form={form} layout="vertical" size="small">
          <Title level={5} style={{ marginTop: 0 }}>发货计划信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="计划号_display" label="计划号">
              <Input disabled />
            </Form.Item>
            <Form.Item name="日期" label="日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="发货日期" label="发货日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="销售类型" label="销售类型">
              <Select allowClear>
                <Option value="外销">外销</Option>
                <Option value="内销">内销</Option>
              </Select>
            </Form.Item>
            <Form.Item name="订单号" label="订单号">
              <Input />
            </Form.Item>
            <Form.Item name="买方简称" label="买方简称">
              <Input />
            </Form.Item>
            <Form.Item name="买方名称" label="买方名称" style={{ gridColumn: 'span 2' }}>
              <Input />
            </Form.Item>
            <Form.Item name="发票号" label="发票号">
              <Input />
            </Form.Item>
            <Form.Item name="所属公司" label="所属公司">
              <Input />
            </Form.Item>
            <Form.Item name="业务员" label="业务员">
              <Input />
            </Form.Item>
            <Form.Item name="制单员名称" label="制单员">
              <Input />
            </Form.Item>
            <Form.Item name="备注" label="备注" style={{ gridColumn: 'span 4' }}>
              <Input />
            </Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 8 }}>
            <Title level={5} style={{ margin: 0 }}>发货明细</Title>
            <Space>
              <Typography.Text type="secondary">
                共 {lines.length} 行 | 总数量: {totalQty.toFixed(2)} | 总金额: {totalAmt.toFixed(2)}
              </Typography.Text>
              <Button size="small" icon={<PlusOutlined />} onClick={addLine}>添加行</Button>
            </Space>
          </div>
          <Table
            dataSource={lines}
            rowKey="_key"
            columns={lineColumns}
            pagination={false}
            size="small"
            scroll={{ x: 1100 }}
            style={{ marginBottom: 16 }}
          />
        </Form>
      )}
    </Modal>
  )
}
