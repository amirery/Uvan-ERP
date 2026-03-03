import { useEffect, useState } from 'react'
import {
  Drawer, Form, Input, DatePicker, Select, Button, Space, Table,
  Typography, InputNumber, message, Spin, Popconfirm,
} from 'antd'
import { PlusOutlined, DeleteOutlined } from '@ant-design/icons'
import dayjs from 'dayjs'
import { xshtApi, type SaveXshtLineRequest } from '@/api/xsht'
import type { ProductItem } from '@/api/products'
import ProductSelect from '@/components/base/ProductSelect'

const { Option } = Select

interface Props {
  open: boolean
  contractNo: string | null
  onClose: () => void
  onSaved: () => void
}

interface LineRow extends SaveXshtLineRequest {
  _key: number
}

let keyCounter = 0
const nextKey = () => ++keyCounter

const CONTRACT_TYPES = ['内销', '外销', '电商']
const PAY_MODES = ['T/T', 'L/C', 'D/P', 'D/A', 'O/A', '现金', '支票', '银行转账']

function emptyLine(): LineRow {
  return { _key: nextKey() }
}

/** 带左侧色条的分区标题 */
function SectionTitle({ title }: { title: string }) {
  return (
    <div style={{
      display: 'flex',
      alignItems: 'center',
      gap: 8,
      marginBottom: 14,
      paddingLeft: 10,
      borderLeft: '3px solid #4f46e5',
    }}>
      <span style={{ fontSize: 14, fontWeight: 600, color: '#111827' }}>{title}</span>
    </div>
  )
}

/** 浅灰背景的分区卡片 */
function SectionCard({ children, style }: { children: React.ReactNode; style?: React.CSSProperties }) {
  return (
    <div style={{
      background: '#f8fafc',
      borderRadius: 10,
      padding: '16px 16px 2px',
      marginBottom: 14,
      border: '1px solid #eef0f4',
      ...style,
    }}>
      {children}
    </div>
  )
}

export default function XshtEdit({ open, contractNo, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [lines, setLines] = useState<LineRow[]>([emptyLine()])
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = contractNo !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      xshtApi.nextNo().then(no => form.setFieldValue('合同号_display', no)).catch(() => {})
      setLines([emptyLine()])
      return
    }
    setLoading(true)
    xshtApi.get(contractNo!).then(d => {
      form.setFieldsValue({
        合同号_display: d.合同号,
        日期: d.日期 ? dayjs(d.日期) : undefined,
        合同类型: d.合同类型,
        买方简称: d.买方简称,
        买方名称: d.买方名称,
        买方地址: d.买方地址,
        买方电话: d.买方电话,
        买方代表: d.买方代表,
        卖方简称: d.卖方简称,
        卖方代表: d.卖方代表,
        交货日期: d.交货日期 ? dayjs(d.交货日期) : undefined,
        签订地址: d.签订地址,
        商品描述: d.商品描述,
        合同条款: d.合同条款,
        备注: d.备注,
        业务员编号: d.业务员编号,
        业务员名称: d.业务员名称,
      })
      setLines(d.lines.map(l => ({
        _key: nextKey(),
        序号: l.序号 ?? undefined,
        产品编号: l.产品编号 ?? undefined,
        产品名称: l.产品名称 ?? undefined,
        产品规格: l.产品规格 ?? undefined,
        颜色: l.颜色 ?? undefined,
        数量: l.数量 ?? undefined,
        数量单位: l.数量单位 ?? undefined,
        单价: l.单价 ?? undefined,
        金额: l.金额 ?? undefined,
        箱数: l.箱数 ?? undefined,
        备注: l.备注 ?? undefined,
      })))
    }).catch(() => message.error('加载合同数据失败'))
      .finally(() => setLoading(false))
  }, [open, contractNo])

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
        合同类型: values.合同类型,
        买方简称: values.买方简称,
        买方名称: values.买方名称,
        买方地址: values.买方地址,
        买方电话: values.买方电话,
        买方代表: values.买方代表,
        卖方简称: values.卖方简称,
        卖方代表: values.卖方代表,
        交货日期: values.交货日期 ? (values.交货日期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        签订地址: values.签订地址,
        商品描述: values.商品描述,
        合同条款: values.合同条款,
        备注: values.备注,
        业务员编号: values.业务员编号,
        业务员名称: values.业务员名称,
        lines: lines.map(({ _key, ...rest }) => rest),
      }
      if (isEdit) {
        await xshtApi.update(contractNo!, req)
        message.success('合同已保存')
      } else {
        await xshtApi.create(req)
        message.success('合同已创建')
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
      title: '产品编号', dataIndex: '产品编号', width: 170,
      render: (_: any, r: LineRow) => (
        <ProductSelect
          value={r.产品编号}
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
      title: '产品名称', dataIndex: '产品名称', width: 150,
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
      title: '数量', dataIndex: '数量', width: 85,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.数量} min={0}
          onChange={v => updateLine(r._key, '数量', v ?? undefined)} />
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
      title: '单价', dataIndex: '单价', width: 90,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.单价} min={0} precision={4}
          onChange={v => updateLine(r._key, '单价', v ?? undefined)} />
      ),
    },
    {
      title: '金额', dataIndex: '金额', width: 100,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.金额} min={0} precision={2}
          onChange={v => updateLine(r._key, '金额', v ?? undefined)} />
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
    <Drawer
      open={open}
      onClose={onClose}
      title={isEdit ? `编辑销售合同 ${contractNo}` : '新建销售合同'}
      width="min(1200px, 96vw)"
      extra={
        <Space>
          <Button onClick={onClose}>取消</Button>
          <Button type="primary" loading={saving} onClick={handleSave}>保存</Button>
        </Space>
      }
      styles={{ body: { padding: '20px 24px', background: '#f5f7fa' } }}
      destroyOnClose
    >
      {loading ? (
        <div style={{ display: 'flex', justifyContent: 'center', padding: 60 }}>
          <Spin size="large" />
        </div>
      ) : (
        <Form form={form} layout="vertical" size="small">

          {/* ── 合同信息 ── */}
          <SectionCard>
            <SectionTitle title="合同信息" />
            <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
              <Form.Item name="合同号_display" label="合同号">
                <Input disabled />
              </Form.Item>
              <Form.Item name="日期" label="合同日期">
                <DatePicker style={{ width: '100%' }} />
              </Form.Item>
              <Form.Item name="合同类型" label="合同类型">
                <Select allowClear>
                  {CONTRACT_TYPES.map(t => <Option key={t} value={t}>{t}</Option>)}
                </Select>
              </Form.Item>
              <Form.Item name="交货日期" label="交货日期">
                <DatePicker style={{ width: '100%' }} />
              </Form.Item>
            </div>
          </SectionCard>

          {/* ── 买方信息 ── */}
          <SectionCard>
            <SectionTitle title="买方信息" />
            <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
              <Form.Item name="买方简称" label="买方简称">
                <Input />
              </Form.Item>
              <Form.Item name="买方名称" label="买方全称">
                <Input />
              </Form.Item>
              <Form.Item name="买方代表" label="买方代表">
                <Input />
              </Form.Item>
              <Form.Item name="买方电话" label="买方电话">
                <Input />
              </Form.Item>
              <Form.Item name="买方地址" label="买方地址" style={{ gridColumn: 'span 2' }}>
                <Input />
              </Form.Item>
              <Form.Item name="卖方简称" label="卖方简称">
                <Input />
              </Form.Item>
              <Form.Item name="卖方代表" label="卖方代表">
                <Input />
              </Form.Item>
            </div>
          </SectionCard>

          {/* ── 合同条款 ── */}
          <SectionCard>
            <SectionTitle title="合同条款" />
            <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
              <Form.Item name="签订地址" label="签订地址" style={{ gridColumn: 'span 2' }}>
                <Input />
              </Form.Item>
              <Form.Item name="付款方式" label="付款方式">
                <Select allowClear>
                  {PAY_MODES.map(p => <Option key={p} value={p}>{p}</Option>)}
                </Select>
              </Form.Item>
              <Form.Item name="业务员名称" label="业务员">
                <Input />
              </Form.Item>
            </div>
            <Form.Item name="商品描述" label="商品描述">
              <Input.TextArea rows={2} />
            </Form.Item>
            <Form.Item name="合同条款" label="合同条款">
              <Input.TextArea rows={2} />
            </Form.Item>
            <Form.Item name="备注" label="备注">
              <Input.TextArea rows={2} />
            </Form.Item>
            <Form.Item name="业务员编号" hidden><Input /></Form.Item>
          </SectionCard>

          {/* ── 合同明细 ── */}
          <div style={{
            background: '#ffffff',
            borderRadius: 10,
            border: '1px solid #eef0f4',
            overflow: 'hidden',
          }}>
            {/* 明细表头 */}
            <div style={{
              display: 'flex',
              justifyContent: 'space-between',
              alignItems: 'center',
              padding: '12px 16px',
              borderBottom: '1px solid #eef0f4',
              background: '#f8fafc',
            }}>
              <div style={{
                display: 'flex',
                alignItems: 'center',
                gap: 8,
                paddingLeft: 10,
                borderLeft: '3px solid #4f46e5',
              }}>
                <span style={{ fontSize: 14, fontWeight: 600, color: '#111827' }}>合同明细</span>
                <span style={{
                  background: '#ede9fe',
                  color: '#4f46e5',
                  fontSize: 12,
                  fontWeight: 600,
                  padding: '1px 8px',
                  borderRadius: 10,
                }}>
                  {lines.length} 行
                </span>
              </div>
              <Space>
                <Typography.Text type="secondary" style={{ fontSize: 12 }}>
                  总数量: <strong>{totalQty.toFixed(2)}</strong>
                  &nbsp;&nbsp;总金额: <strong>{totalAmt.toFixed(2)}</strong>
                </Typography.Text>
                <Button
                  size="small"
                  type="primary"
                  ghost
                  icon={<PlusOutlined />}
                  onClick={addLine}
                >
                  添加行
                </Button>
              </Space>
            </div>

            {/* 明细表格 */}
            <div style={{ padding: '0 0 8px' }}>
              <Table
                dataSource={lines}
                rowKey="_key"
                columns={lineColumns}
                pagination={false}
                size="small"
                scroll={{ x: 1060 }}
              />
            </div>
          </div>

        </Form>
      )}
    </Drawer>
  )
}
