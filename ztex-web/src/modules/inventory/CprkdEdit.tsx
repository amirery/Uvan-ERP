import { useEffect, useRef, useState } from 'react'
import {
  Modal, Form, Input, DatePicker, Button, Space, Table,
  Typography, Divider, InputNumber, message, Spin, Popconfirm,
} from 'antd'
import { PlusOutlined, DeleteOutlined } from '@ant-design/icons'
import dayjs from 'dayjs'
import { cprkdApi, type SaveCprkdLineRequest } from '@/api/cprkd'
import ProductSelect from '@/components/base/ProductSelect'
import type { ProductItem } from '@/api/products'

const { Title } = Typography

interface Props {
  open: boolean
  no: string | null
  onClose: () => void
  onSaved: () => void
}

interface LineRow extends SaveCprkdLineRequest {
  _key: number
}

let keyCounter = 0
const nextKey = () => ++keyCounter

function emptyLine(): LineRow {
  return { _key: nextKey() }
}

export default function CprkdEdit({ open, no, onClose, onSaved }: Props) {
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
      cprkdApi.nextNo().then(n => form.setFieldValue('入库单号_display', n)).catch(() => {})
      setLines([emptyLine()])
      return
    }
    setLoading(true)
    cprkdApi.get(no!).then(d => {
      form.setFieldsValue({
        入库单号_display: d.入库单号,
        日期: d.日期 ? dayjs(d.日期) : undefined,
        送货日期: d.送货日期 ? dayjs(d.送货日期) : undefined,
        产品类型: d.产品类型,
        公司抬头: d.公司抬头,
        订单号: d.订单号,
        仓库名称: d.仓库名称,
        品名简述: d.品名简述,
        部门名称: d.部门名称,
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
        数量: l.数量 ?? undefined,
        数量单位: l.数量单位 ?? undefined,
        箱数: l.箱数 ?? undefined,
        含税单价: l.含税单价 ?? undefined,
        含税金额: l.含税金额 ?? undefined,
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
      if (field === '数量' || field === '含税单价') {
        const qty = field === '数量' ? value : l.数量
        const price = field === '含税单价' ? value : l.含税单价
        if (qty != null && price != null) {
          updated.含税金额 = parseFloat((qty * price).toFixed(4))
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
      const req = {
        日期: values.日期 ? (values.日期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        产品类型: values.产品类型,
        送货日期: values.送货日期 ? (values.送货日期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        公司抬头: values.公司抬头,
        订单号: values.订单号,
        仓库名称: values.仓库名称,
        品名简述: values.品名简述,
        部门名称: values.部门名称,
        制单员名称: values.制单员名称,
        备注: values.备注,
        lines: lines.map(({ _key, ...rest }) => rest),
      }
      if (isEdit) {
        await cprkdApi.update(no!, req)
        message.success('成品入库单已保存')
      } else {
        await cprkdApi.create(req)
        message.success('成品入库单已创建')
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
        <Input size="small" value={r.序号} onChange={e => updateLine(r._key, '序号', e.target.value)} />
      ),
    },
    {
      title: '订单号', dataIndex: '订单号', width: 110,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.订单号 ?? undefined} onChange={e => updateLine(r._key, '订单号', e.target.value)} />
      ),
    },
    {
      title: '产品编号', dataIndex: '产品编号', width: 150,
      render: (_: any, r: LineRow) => (
        <ProductSelect
          value={r.产品编号 ?? undefined}
          onChange={(val: string, item?: ProductItem) => {
            updateLine(r._key, '产品编号', val)
            if (item?.productName) updateLine(r._key, '产品名称', item.productName)
            if (item?.spec) updateLine(r._key, '产品规格', item.spec)
          }}
        />
      ),
    },
    {
      title: '产品名称', dataIndex: '产品名称', width: 140,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.产品名称 ?? undefined} onChange={e => updateLine(r._key, '产品名称', e.target.value)} />
      ),
    },
    {
      title: '规格', dataIndex: '产品规格', width: 100,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.产品规格 ?? undefined} onChange={e => updateLine(r._key, '产品规格', e.target.value)} />
      ),
    },
    {
      title: '颜色', dataIndex: '颜色', width: 80,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.颜色 ?? undefined} onChange={e => updateLine(r._key, '颜色', e.target.value)} />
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
      title: '单位', dataIndex: '数量单位', width: 60,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.数量单位 ?? undefined} onChange={e => updateLine(r._key, '数量单位', e.target.value)} />
      ),
    },
    {
      title: '箱数', dataIndex: '箱数', width: 72,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.箱数} min={0}
          onChange={v => updateLine(r._key, '箱数', v ?? undefined)} />
      ),
    },
    {
      title: '含税单价', dataIndex: '含税单价', width: 90,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.含税单价} min={0} precision={4}
          onChange={v => updateLine(r._key, '含税单价', v ?? undefined)} />
      ),
    },
    {
      title: '含税金额', dataIndex: '含税金额', width: 90,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.含税金额} min={0} precision={2}
          onChange={v => updateLine(r._key, '含税金额', v ?? undefined)} />
      ),
    },
    {
      title: '备注', dataIndex: '备注', width: 110,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.备注 ?? undefined} onChange={e => updateLine(r._key, '备注', e.target.value)} />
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
          {isEdit ? `编辑成品入库单 ${no}` : '新建成品入库单'}
        </div>
      }
      width={900}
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
          <Title level={5} style={{ marginTop: 0 }}>入库单信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="入库单号_display" label="入库单号">
              <Input disabled />
            </Form.Item>
            <Form.Item name="日期" label="日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="送货日期" label="送货日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="订单号" label="订单号">
              <Input />
            </Form.Item>
            <Form.Item name="仓库名称" label="仓库名称">
              <Input />
            </Form.Item>
            <Form.Item name="公司抬头" label="公司抬头">
              <Input />
            </Form.Item>
            <Form.Item name="品名简述" label="品名简述">
              <Input />
            </Form.Item>
            <Form.Item name="制单员名称" label="制单员">
              <Input />
            </Form.Item>
            <Form.Item name="部门名称" label="部门名称">
              <Input />
            </Form.Item>
            <Form.Item name="备注" label="备注" style={{ gridColumn: 'span 3' }}>
              <Input />
            </Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 8 }}>
            <Title level={5} style={{ margin: 0 }}>入库明细</Title>
            <Button size="small" icon={<PlusOutlined />} onClick={addLine}>添加行</Button>
          </div>

          <Table
            dataSource={lines}
            rowKey="_key"
            columns={lineColumns}
            pagination={false}
            size="small"
            scroll={{ x: 1060 }}
            style={{ marginBottom: 16 }}
          />
        </Form>
      )}
    </Modal>
  )
}
