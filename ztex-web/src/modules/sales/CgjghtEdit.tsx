import { useEffect, useState } from 'react'
import {
  Drawer, Form, Input, DatePicker, Select, Button, Space, Table,
  Typography, Divider, InputNumber, message, Spin, Popconfirm,
} from 'antd'
import { PlusOutlined, DeleteOutlined } from '@ant-design/icons'
import dayjs from 'dayjs'
import { cgjghtApi, type SaveCgjghtLineRequest } from '@/api/cgjght'
import type { CustomerListItem } from '@/api/customers'
import type { ProductItem } from '@/api/products'
import CustomerSelect from '@/components/base/CustomerSelect'
import ProductSelect from '@/components/base/ProductSelect'

const { Title } = Typography
const { Option } = Select

interface Props {
  open: boolean
  contractNo: string | null
  onClose: () => void
  onSaved: () => void
}

interface LineRow extends SaveCgjghtLineRequest {
  _key: number
}

let keyCounter = 0
const nextKey = () => ++keyCounter

const CURRENCIES = ['USD', 'EUR', 'GBP', 'JPY', 'CNY', 'HKD']
const PAY_MODES = ['T/T', 'L/C', 'D/P', 'D/A', 'O/A', '现金']

function emptyLine(): LineRow {
  return { _key: nextKey() }
}

export default function CgjghtEdit({ open, contractNo, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [lines, setLines] = useState<LineRow[]>([emptyLine()])
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = contractNo !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      cgjghtApi.nextNo().then(no => form.setFieldValue('合同编号_display', no)).catch(() => {})
      setLines([emptyLine()])
      return
    }
    setLoading(true)
    cgjghtApi.get(contractNo!).then(d => {
      form.setFieldsValue({
        合同编号_display: d.合同编号,
        签订时间: d.签订时间 ? dayjs(d.签订时间) : undefined,
        外销合同号: d.外销合同号,
        客户编号: d.客户编号,
        客户简称: d.客户简称,
        客户名称: d.客户名称,
        签订地点: d.签订地点,
        合同类型: d.合同类型,
        币别: d.币别,
        汇率: d.汇率,
        出货日期: d.出货日期 ? dayjs(d.出货日期) : undefined,
        付款方式: d.付款方式,
        业务员编号: d.业务员编号,
        业务员名称: d.业务员名称,
        备注: d.备注,
      })
      setLines(d.lines.map(l => ({
        _key: nextKey(),
        序号: l.序号 ?? undefined,
        产品编号: l.产品编号 ?? undefined,
        产品名称: l.产品名称 ?? undefined,
        产品规格: l.产品规格 ?? undefined,
        数量: l.数量 ?? undefined,
        数量单位: l.数量单位 ?? undefined,
        单价: l.单价 ?? undefined,
        金额: l.金额 ?? undefined,
        外销合同号: l.外销合同号 ?? undefined,
        包装方式: l.包装方式 ?? undefined,
        交货时间: l.交货时间 ?? undefined,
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
          updated.金额 = parseFloat((qty * Number(price)).toFixed(4))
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
        签订时间: values.签订时间 ? (values.签订时间 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        外销合同号: values.外销合同号,
        客户编号: values.客户编号,
        客户简称: values.客户简称,
        客户名称: values.客户名称,
        签订地点: values.签订地点,
        合同类型: values.合同类型,
        币别: values.币别,
        汇率: values.汇率,
        出货日期: values.出货日期 ? (values.出货日期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        付款方式: values.付款方式,
        业务员编号: values.业务员编号,
        业务员名称: values.业务员名称,
        备注: values.备注,
        lines: lines.map(({ _key, ...rest }) => rest),
      }
      if (isEdit) {
        await cgjghtApi.update(contractNo!, req)
        message.success('合同已保存')
      } else {
        await cgjghtApi.create(req)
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
  const totalAmt = lines.reduce((s, l) => s + Number(l.金额 ?? 0), 0)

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
        <InputNumber size="small" style={{ width: '100%' }} value={r.单价 as any} min={0} precision={4}
          onChange={v => updateLine(r._key, '单价', v ?? undefined)} />
      ),
    },
    {
      title: '金额', dataIndex: '金额', width: 100,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.金额 as any} min={0} precision={2}
          onChange={v => updateLine(r._key, '金额', v ?? undefined)} />
      ),
    },
    {
      title: '外销合同号', dataIndex: '外销合同号', width: 120,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.外销合同号}
          onChange={e => updateLine(r._key, '外销合同号', e.target.value)} />
      ),
    },
    {
      title: '包装方式', dataIndex: '包装方式', width: 90,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.包装方式}
          onChange={e => updateLine(r._key, '包装方式', e.target.value)} />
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
      title={isEdit ? `编辑购销合同 ${contractNo}` : '新建购销合同'}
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
        <div style={{ display: 'flex', justifyContent: 'center', padding: 60 }}>
          <Spin size="large" />
        </div>
      ) : (
        <Form form={form} layout="vertical" size="small">
          <Title level={5} style={{ marginTop: 0 }}>合同信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="合同编号_display" label="合同编号">
              <Input disabled />
            </Form.Item>
            <Form.Item name="签订时间" label="签订时间">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="外销合同号" label="外销合同号">
              <Input />
            </Form.Item>
            <Form.Item name="合同类型" label="合同类型">
              <Input />
            </Form.Item>
          </div>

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
            <Form.Item name="签订地点" label="签订地点">
              <Input />
            </Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="币别" label="结算币别">
              <Select allowClear>
                {CURRENCIES.map(c => <Option key={c} value={c}>{c}</Option>)}
              </Select>
            </Form.Item>
            <Form.Item name="汇率" label="汇率">
              <InputNumber style={{ width: '100%' }} min={0} precision={4} />
            </Form.Item>
            <Form.Item name="付款方式" label="付款方式">
              <Select allowClear>
                {PAY_MODES.map(p => <Option key={p} value={p}>{p}</Option>)}
              </Select>
            </Form.Item>
            <Form.Item name="出货日期" label="出货日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="业务员名称" label="业务员">
              <Input />
            </Form.Item>
          </div>
          <Form.Item name="备注" label="备注">
            <Input.TextArea rows={2} />
          </Form.Item>
          <Form.Item name="业务员编号" hidden><Input /></Form.Item>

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
            scroll={{ x: 1100 }}
            style={{ marginBottom: 16 }}
          />
        </Form>
      )}
    </Drawer>
  )
}
