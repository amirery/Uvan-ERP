import { useEffect, useRef, useState } from 'react'
import {
  Modal, Form, Input, DatePicker, Select, Button, Space, Table,
  Typography, Divider, InputNumber, message, Spin, Popconfirm,
} from 'antd'
import { PlusOutlined, DeleteOutlined } from '@ant-design/icons'
import dayjs from 'dayjs'
import { wxhtApi, type SaveContractLineRequest } from '@/api/salesContracts'
import type { CustomerListItem } from '@/api/customers'
import type { ProductItem } from '@/api/products'
import CustomerSelect from '@/components/base/CustomerSelect'
import ProductSelect from '@/components/base/ProductSelect'

const { Title } = Typography
const { Option } = Select

interface Props {
  open: boolean
  contractNo: string | null   // null = create mode
  onClose: () => void
  onSaved: () => void
}

interface LineRow extends SaveContractLineRequest {
  _key: number
}

let keyCounter = 0
const nextKey = () => ++keyCounter

const CURRENCIES = ['USD', 'EUR', 'GBP', 'JPY', 'CNY', 'HKD']
const TRADE_TERMS = ['FOB', 'CIF', 'CFR', 'EXW', 'DDP', 'DAP', 'FCA']
const PAY_MODES = ['T/T', 'L/C', 'D/P', 'D/A', 'O/A', '现金']
const SHIP_MODES = ['海运', '空运', '陆运', '快递', '多式联运']

function emptyLine(): LineRow {
  return { _key: nextKey() }
}

export default function WxhtEdit({ open, contractNo, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [lines, setLines] = useState<LineRow[]>([emptyLine()])
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = contractNo !== null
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
      wxhtApi.nextNo().then(no => form.setFieldValue('合同号_display', no)).catch(() => {})
      setLines([emptyLine()])
      return
    }
    setLoading(true)
    wxhtApi.get(contractNo!).then(d => {
      form.setFieldsValue({
        合同号_display: d.合同号,
        日期: d.日期 ? dayjs(d.日期) : undefined,
        客户编号: d.客户编号,
        客户简称: d.客户简称,
        客户名称: d.客户名称,
        客户订单号: d.客户订单号,
        外币币别: d.外币币别,
        贸易方式: d.贸易方式,
        价格条款: d.价格条款,
        付款方式: d.付款方式,
        付款说明: d.付款说明,
        装船时间: d.装船时间 ? dayjs(d.装船时间) : undefined,
        运输方式: d.运输方式,
        起运港口: d.起运港口,
        目的港口: d.目的港口,
        备货天数: d.备货天数,
        业务员编号: d.业务员编号,
        业务员名称: d.业务员名称,
        备注: d.备注,
        品名简述: d.品名简述,
      })
      setLines(d.lines.map(l => ({
        _key: nextKey(),
        序号: l.序号 ?? undefined,
        产品编号: l.产品编号 ?? undefined,
        产品名称: l.产品名称 ?? undefined,
        产品规格: l.产品规格 ?? undefined,
        颜色: l.颜色 ?? undefined,
        产品数量: l.产品数量 ?? undefined,
        数量单位: l.数量单位 ?? undefined,
        产品单价: l.产品单价 ?? undefined,
        总金额: l.总金额 ?? undefined,
        收购单价: l.收购单价 ?? undefined,
        收购金额: l.收购金额 ?? undefined,
        箱数: l.箱数 ?? undefined,
        包装方式: l.包装方式 ?? undefined,
        备注: l.备注 ?? undefined,
        交货时间: l.交货时间 ?? undefined,
      })))
    }).catch(() => message.error('加载合同数据失败'))
      .finally(() => setLoading(false))
  }, [open, contractNo])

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
    const onUp = () => {
      draggingRef.current = false
    }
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
      if (field === '产品数量' || field === '产品单价') {
        const qty = field === '产品数量' ? value : l.产品数量
        const price = field === '产品单价' ? value : l.产品单价
        if (qty != null && price != null) {
          updated.总金额 = parseFloat((qty * price).toFixed(4))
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
      const req = {
        日期: values.日期 ? (values.日期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        客户编号: values.客户编号,
        客户简称: values.客户简称,
        客户名称: values.客户名称,
        客户订单号: values.客户订单号,
        外币币别: values.外币币别,
        贸易方式: values.贸易方式,
        价格条款: values.价格条款,
        付款方式: values.付款方式,
        付款说明: values.付款说明,
        装船时间: values.装船时间 ? (values.装船时间 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        运输方式: values.运输方式,
        起运港口: values.起运港口,
        目的港口: values.目的港口,
        备货天数: values.备货天数,
        业务员编号: values.业务员编号,
        业务员名称: values.业务员名称,
        备注: values.备注,
        品名简述: values.品名简述,
        lines: lines.map(({ _key, ...rest }) => rest),
      }
      if (isEdit) {
        await wxhtApi.update(contractNo!, req)
        message.success('合同已保存')
      } else {
        await wxhtApi.create(req)
        message.success('合同已创建')
      }
      onSaved()
    } catch (e: any) {
      message.error(e.response?.data?.message ?? '保存失败')
    } finally {
      setSaving(false)
    }
  }

  const totalQty = lines.reduce((s, l) => s + (l.产品数量 ?? 0), 0)
  const totalAmt = lines.reduce((s, l) => s + (l.总金额 ?? 0), 0)

  const lineColumns = [
    {
      title: '序号', dataIndex: '序号', width: 52,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.序号}
          onChange={e => updateLine(r._key, '序号', e.target.value)} />
      ),
    },
    {
      title: '产品编号', dataIndex: '产品编号', width: 170,
      render: (_: any, r: LineRow) => (
        <ProductSelect
          value={r.产品编号}
          customerShortName={form.getFieldValue('客户简称')}
          onChange={(val: string, item?: ProductItem) => {
            updateLine(r._key, '产品编号', val)
            if (item?.productName) updateLine(r._key, '产品名称', item.productName)
            if (item?.spec) updateLine(r._key, '产品规格', item.spec)
            if (item?.unit) updateLine(r._key, '数量单位', item.unit)
          }}
        />
      ),
    },
    {
      title: '产品名称', dataIndex: '产品名称', width: 160,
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
      title: '颜色', dataIndex: '颜色', width: 80,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.颜色}
          onChange={e => updateLine(r._key, '颜色', e.target.value)} />
      ),
    },
    {
      title: '数量', dataIndex: '产品数量', width: 85,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.产品数量} min={0}
          onChange={v => updateLine(r._key, '产品数量', v ?? undefined)} />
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
      title: '单价', dataIndex: '产品单价', width: 90,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.产品单价} min={0} precision={4}
          onChange={v => updateLine(r._key, '产品单价', v ?? undefined)} />
      ),
    },
    {
      title: '金额', dataIndex: '总金额', width: 100,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.总金额} min={0} precision={2}
          onChange={v => updateLine(r._key, '总金额', v ?? undefined)} />
      ),
    },
    {
      title: '交货时间', dataIndex: '交货时间', width: 100,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.交货时间}
          onChange={e => updateLine(r._key, '交货时间', e.target.value)} />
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
          {isEdit ? `编辑外销合同 ${contractNo}` : '新建外销合同'}
        </div>
      }
      width="min(1200px, 96vw)"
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

          {/* ── 合同基本信息 ── */}
          <Title level={5} style={{ marginTop: 0 }}>合同信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="合同号_display" label="合同号">
              <Input disabled />
            </Form.Item>
            <Form.Item name="日期" label="合同日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="外币币别" label="结算币别">
              <Select allowClear>
                {CURRENCIES.map(c => <Option key={c} value={c}>{c}</Option>)}
              </Select>
            </Form.Item>
            <Form.Item name="贸易方式" label="贸易方式">
              <Select allowClear>
                {TRADE_TERMS.map(t => <Option key={t} value={t}>{t}</Option>)}
              </Select>
            </Form.Item>
          </div>

          {/* 客户信息 */}
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="客户编号" label="客户"
              rules={[{ required: true, message: '请选择客户' }]}>
              <CustomerSelect
                onChange={(_val: string, item?: CustomerListItem) => {
                  if (item) {
                    form.setFieldValue('客户简称', item.shortName)
                    form.setFieldValue('客户名称', item.fullName)
                  }
                }}
              />
            </Form.Item>
            <Form.Item name="客户简称" label="客户简称">
              <Input />
            </Form.Item>
            <Form.Item name="客户名称" label="客户全称">
              <Input />
            </Form.Item>
            <Form.Item name="客户订单号" label="客户订单号">
              <Input />
            </Form.Item>
          </div>

          {/* ── 合同条款 ── */}
          <Divider style={{ margin: '8px 0' }} />
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="价格条款" label="价格条款">
              <Select allowClear>
                {TRADE_TERMS.map(t => <Option key={t} value={t}>{t}</Option>)}
              </Select>
            </Form.Item>
            <Form.Item name="付款方式" label="付款方式">
              <Select allowClear>
                {PAY_MODES.map(p => <Option key={p} value={p}>{p}</Option>)}
              </Select>
            </Form.Item>
            <Form.Item name="运输方式" label="运输方式">
              <Select allowClear>
                {SHIP_MODES.map(s => <Option key={s} value={s}>{s}</Option>)}
              </Select>
            </Form.Item>
            <Form.Item name="装船时间" label="装船时间">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="起运港口" label="起运港口">
              <Input />
            </Form.Item>
            <Form.Item name="目的港口" label="目的港口">
              <Input />
            </Form.Item>
            <Form.Item name="备货天数" label="备货天数">
              <InputNumber style={{ width: '100%' }} min={0} />
            </Form.Item>
            <Form.Item name="业务员名称" label="业务员">
              <Input />
            </Form.Item>
          </div>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(2, 1fr)', gap: '0 16px' }}>
            <Form.Item name="付款说明" label="付款说明">
              <Input />
            </Form.Item>
            <Form.Item name="品名简述" label="品名简述">
              <Input />
            </Form.Item>
          </div>
          <Form.Item name="备注" label="备注">
            <Input.TextArea rows={2} />
          </Form.Item>

          <Form.Item name="业务员编号" hidden><Input /></Form.Item>

          {/* ── 明细行 ── */}
          <Divider style={{ margin: '8px 0' }} />
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 8 }}>
            <Title level={5} style={{ margin: 0 }}>合同明细</Title>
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
            scroll={{ x: 1020 }}
            style={{ marginBottom: 16 }}
          />
        </Form>
      )}
    </Modal>
  )
}
