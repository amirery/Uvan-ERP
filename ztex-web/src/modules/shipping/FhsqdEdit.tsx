import { useEffect, useRef, useState } from 'react'
import {
  Modal, Form, Input, DatePicker, Button, Space, Table,
  Typography, Divider, InputNumber, message, Spin, Popconfirm,
} from 'antd'
import { PlusOutlined, DeleteOutlined } from '@ant-design/icons'
import dayjs from 'dayjs'
import { fhsqdApi, type SaveFhsqdLineRequest } from '@/api/fhsqd'

const { Title } = Typography

interface Props {
  open: boolean
  no: string | null
  onClose: () => void
  onSaved: () => void
}

interface LineRow extends SaveFhsqdLineRequest {
  _key: number
}

let keyCounter = 0
const nextKey = () => ++keyCounter

function emptyLine(): LineRow {
  return { _key: nextKey() }
}

export default function FhsqdEdit({ open, no, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [lines, setLines] = useState<LineRow[]>([emptyLine()])
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = no !== null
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
      fhsqdApi.nextNo().then(n => form.setFieldValue('申请单号_display', n)).catch(() => {})
      setLines([emptyLine()])
      return
    }
    setLoading(true)
    fhsqdApi.get(no!).then(d => {
      form.setFieldsValue({
        申请单号_display: d.申请单号,
        日期: d.日期 ? dayjs(d.日期) : undefined,
        买方简称: d.买方简称,
        买方名称: d.买方名称,
        卖方简称: d.卖方简称,
        申请人: d.申请人,
        业务员名称: d.业务员名称,
        部门名称: d.部门名称,
        商品描述: d.商品描述,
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
        出货数量: l.出货数量 ?? undefined,
        单价: l.单价 ?? undefined,
        金额: l.金额 ?? undefined,
        备注: l.备注 ?? undefined,
      })))
    }).catch(() => message.error('加载数据失败'))
      .finally(() => setLoading(false))
  }, [open, no])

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
      if (field === '出货数量' || field === '单价') {
        const qty = field === '出货数量' ? value : l.出货数量
        const price = field === '单价' ? value : l.单价
        if (qty != null && price != null) {
          updated.金额 = parseFloat((qty * price).toFixed(4))
        }
      }
      return updated
    }))
  }

  function addLine() {
    setLines(prev => [...prev, emptyLine()])
  }

  function removeLine(key: number) {
    setLines(prev => prev.filter(l => l._key !== key))
  }

  async function handleSave() {
    const values = await form.validateFields()
    setSaving(true)
    try {
      const fmt = (v: any) => v ? (v as dayjs.Dayjs).format('YYYY-MM-DD') : undefined
      const req = {
        日期: fmt(values.日期),
        买方简称: values.买方简称,
        买方名称: values.买方名称,
        卖方简称: values.卖方简称,
        申请人: values.申请人,
        业务员名称: values.业务员名称,
        部门名称: values.部门名称,
        商品描述: values.商品描述,
        备注: values.备注,
        lines: lines.map(({ _key, ...rest }) => rest),
      }
      if (isEdit) {
        await fhsqdApi.update(no!, req)
        message.success('发货申请单已保存')
      } else {
        await fhsqdApi.create(req)
        message.success('发货申请单已创建')
      }
      onSaved()
    } catch (e: any) {
      message.error(e.response?.data?.message ?? '保存失败')
    } finally {
      setSaving(false)
    }
  }

  const totalQty = lines.reduce((s, l) => s + (l.出货数量 ?? 0), 0)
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
      title: '颜色', dataIndex: '颜色', width: 75,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.颜色}
          onChange={e => updateLine(r._key, '颜色', e.target.value)} />
      ),
    },
    {
      title: '单位', dataIndex: '数量单位', width: 58,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.数量单位}
          onChange={e => updateLine(r._key, '数量单位', e.target.value)} />
      ),
    },
    {
      title: `出货数量 (${totalQty.toFixed(2)})`, dataIndex: '出货数量', width: 110,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.出货数量} min={0} precision={2}
          onChange={v => updateLine(r._key, '出货数量', v ?? undefined)} />
      ),
    },
    {
      title: '单价', dataIndex: '单价', width: 90,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.单价} min={0} precision={4}
          onChange={v => updateLine(r._key, '单价', v ?? undefined)} />
      ),
    },
    {
      title: `金额 (${totalAmt.toFixed(2)})`, dataIndex: '金额', width: 105,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.金额} min={0} precision={2}
          onChange={v => updateLine(r._key, '金额', v ?? undefined)} />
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
          {isEdit ? `编辑发货申请单 ${no}` : '新建发货申请单'}
        </div>
      }
      width="min(1100px, 96vw)"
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
          <Title level={5} style={{ marginTop: 0 }}>申请单信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="申请单号_display" label="申请单号">
              <Input disabled />
            </Form.Item>
            <Form.Item name="日期" label="日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="买方简称" label="买方简称">
              <Input />
            </Form.Item>
            <Form.Item name="买方名称" label="买方名称">
              <Input />
            </Form.Item>
            <Form.Item name="卖方简称" label="卖方简称">
              <Input />
            </Form.Item>
            <Form.Item name="申请人" label="申请人">
              <Input />
            </Form.Item>
            <Form.Item name="业务员名称" label="业务员名称">
              <Input />
            </Form.Item>
            <Form.Item name="部门名称" label="部门名称">
              <Input />
            </Form.Item>
            <Form.Item name="商品描述" label="商品描述" style={{ gridColumn: 'span 2' }}>
              <Input />
            </Form.Item>
            <Form.Item name="备注" label="备注" style={{ gridColumn: 'span 2' }}>
              <Input />
            </Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 8 }}>
            <Title level={5} style={{ margin: 0 }}>发货明细</Title>
            <Button size="small" icon={<PlusOutlined />} onClick={addLine}>添加行</Button>
          </div>

          <Table
            dataSource={lines}
            rowKey="_key"
            columns={lineColumns}
            pagination={false}
            size="small"
            scroll={{ x: 1080 }}
            style={{ marginBottom: 16 }}
          />
        </Form>
      )}
    </Modal>
  )
}
