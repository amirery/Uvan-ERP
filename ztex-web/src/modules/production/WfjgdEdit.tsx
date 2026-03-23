import { useEffect, useRef, useState } from 'react'
import {
  Modal, Form, Input, DatePicker, Button, Space, Table,
  Typography, Divider, InputNumber, message, Spin, Popconfirm,
} from 'antd'
import { PlusOutlined, DeleteOutlined } from '@ant-design/icons'
import dayjs from 'dayjs'
import { wfjgdApi, type SaveWfjgdLineRequest } from '@/api/wfjgd'

const { Title } = Typography

interface Props {
  open: boolean
  billNo: string | null
  onClose: () => void
  onSaved: () => void
}

interface LineRow extends SaveWfjgdLineRequest {
  _key: number
}

let keyCounter = 0
const nextKey = () => ++keyCounter
const emptyLine = (): LineRow => ({ _key: nextKey() })

export default function WfjgdEdit({ open, billNo, onClose, onSaved }: Props) {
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
      wfjgdApi.nextNo().then(no => form.setFieldValue('加工单号_display', no)).catch(() => {})
      setLines([emptyLine()])
      return
    }
    setLoading(true)
    wfjgdApi.get(billNo!).then(d => {
      form.setFieldsValue({
        加工单号_display: d.加工单号,
        交货日期: d.交货日期 ? dayjs(d.交货日期) : undefined,
        领货日期: d.领货日期 ? dayjs(d.领货日期) : undefined,
        订单号: d.订单号,
        加工单位简称: d.加工单位简称,
        加工单位: d.加工单位,
        外发负责人: d.外发负责人,
        业务员名称: d.业务员名称,
        部门名称: d.部门名称,
        备注: d.备注,
      })
      setLines(d.lines.map(l => ({
        _key: nextKey(),
        序号: l.序号 ?? undefined,
        产品编号: l.产品编号 ?? undefined,
        产品名称: l.产品名称 ?? undefined,
        产品规格: l.产品规格 ?? undefined,
        数量: l.数量 ?? undefined,
        加工单价: l.加工单价 ?? undefined,
        计量单位: l.计量单位 ?? undefined,
        加工内容: l.加工内容 ?? undefined,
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
        交货日期: fmt(values.交货日期),
        领货日期: fmt(values.领货日期),
        订单号: values.订单号,
        加工单位编号: values.加工单位编号,
        加工单位简称: values.加工单位简称,
        加工单位: values.加工单位,
        外发负责人: values.外发负责人,
        备注: values.备注,
        部门名称: values.部门名称,
        业务员名称: values.业务员名称,
        lines: lines.map(({ _key, ...rest }) => rest),
      }
      if (isEdit) {
        await wfjgdApi.update(billNo!, req)
        message.success('外发加工单已保存')
      } else {
        await wfjgdApi.create(req)
        message.success('外发加工单已创建')
      }
      onSaved()
    } catch (e: any) {
      message.error(e.response?.data?.message ?? '保存失败')
    } finally {
      setSaving(false)
    }
  }

  const lineColumns = [
    {
      title: '序号', dataIndex: '序号', width: 52,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.序号}
          onChange={e => updateLine(r._key, '序号', e.target.value)} />
      ),
    },
    {
      title: '产品编号', dataIndex: '产品编号', width: 120,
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
      title: '数量', dataIndex: '数量', width: 80,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.数量} min={0} precision={2}
          onChange={v => updateLine(r._key, '数量', v ?? undefined)} />
      ),
    },
    {
      title: '加工单价', dataIndex: '加工单价', width: 90,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.加工单价} min={0} precision={4}
          onChange={v => updateLine(r._key, '加工单价', v ?? undefined)} />
      ),
    },
    {
      title: '计量单位', dataIndex: '计量单位', width: 70,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.计量单位}
          onChange={e => updateLine(r._key, '计量单位', e.target.value)} />
      ),
    },
    {
      title: '加工内容', dataIndex: '加工内容', width: 140,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.加工内容}
          onChange={e => updateLine(r._key, '加工内容', e.target.value)} />
      ),
    },
    {
      title: '备注', dataIndex: '备注', width: 120,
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
          {isEdit ? `编辑外发加工单 ${billNo}` : '新建外发加工单'}
        </div>
      }
      width={860}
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
          <Title level={5} style={{ marginTop: 0 }}>外发加工单信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="加工单号_display" label="加工单号">
              <Input disabled />
            </Form.Item>
            <Form.Item name="交货日期" label="交货日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="领货日期" label="领货日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="订单号" label="订单号">
              <Input />
            </Form.Item>
            <Form.Item name="加工单位简称" label="加工单位简称">
              <Input />
            </Form.Item>
            <Form.Item name="加工单位" label="加工单位" style={{ gridColumn: 'span 2' }}>
              <Input />
            </Form.Item>
            <Form.Item name="外发负责人" label="外发负责人">
              <Input />
            </Form.Item>
            <Form.Item name="业务员名称" label="业务员">
              <Input />
            </Form.Item>
            <Form.Item name="部门名称" label="部门">
              <Input />
            </Form.Item>
            <Form.Item name="备注" label="备注" style={{ gridColumn: 'span 2' }}>
              <Input />
            </Form.Item>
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
            scroll={{ x: 900 }}
            style={{ marginBottom: 16 }}
          />
        </Form>
      )}
    </Modal>
  )
}
