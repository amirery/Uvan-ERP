import { useEffect, useState } from 'react'
import {
  Drawer, Form, Input, DatePicker, Button, Space, Table,
  Typography, Divider, InputNumber, message, Spin, Popconfirm,
} from 'antd'
import { PlusOutlined, DeleteOutlined, PrinterOutlined } from '@ant-design/icons'
import dayjs from 'dayjs'
import { fhdApi, type SaveFhdLineRequest } from '@/api/fhd'

const { Title } = Typography

interface Props {
  open: boolean
  billId: number | null
  onClose: () => void
  onSaved: () => void
}

interface LineRow extends SaveFhdLineRequest {
  _key: number
}

let keyCounter = 0
const nextKey = () => ++keyCounter
const emptyLine = (): LineRow => ({ _key: nextKey() })

export default function FhdEdit({ open, billId, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [lines, setLines] = useState<LineRow[]>([emptyLine()])
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = billId !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      fhdApi.nextNo().then(no => form.setFieldValue('发货单号_display', no)).catch(() => {})
      setLines([emptyLine()])
      return
    }
    setLoading(true)
    fhdApi.get(billId!).then(d => {
      form.setFieldsValue({
        发货单号_display: d.发货单号,
        日期: d.日期 ? dayjs(d.日期) : undefined,
        客户简称: d.客户简称,
        客户名称: d.客户名称,
        收货地址: d.收货地址,
        品牌: d.品牌,
        业务员: d.业务员,
        出货箱数: d.出货箱数,
        出货日期: d.出货日期 ? dayjs(d.出货日期) : undefined,
        商品描述: d.商品描述,
        部门名称: d.部门名称,
        制单员名称: d.制单员名称,
        备注: d.备注,
      })
      setLines(d.lines.map(l => ({
        _key: nextKey(),
        序号: l.序号,
        订单号: l.订单号 ?? undefined,
        产品条码: l.产品条码 ?? undefined,
        花型中文名称: l.花型中文名称 ?? undefined,
        产品规格: l.产品规格 ?? undefined,
        装箱数量: l.装箱数量 ?? undefined,
        箱号: l.箱号 ?? undefined,
        箱数: l.箱数 ?? undefined,
        数量: l.数量 ?? undefined,
        单价: l.单价 ?? undefined,
        金额: l.金额 ?? undefined,
        备注: l.备注 ?? undefined,
      })))
    }).catch(() => message.error('加载数据失败'))
      .finally(() => setLoading(false))
  }, [open, billId])

  function updateLine(key: number, field: keyof LineRow, value: any) {
    setLines(prev => prev.map(l => l._key !== key ? l : { ...l, [field]: value }))
  }
  function addLine() { setLines(prev => [...prev, emptyLine()]) }
  function removeLine(key: number) { setLines(prev => prev.filter(l => l._key !== key)) }

  function handlePrint() {
    const values = form.getFieldsValue()
    const lineRows = lines.map(l => `
      <tr>
        <td>${l.序号 ?? ''}</td>
        <td>${l.订单号 ?? ''}</td>
        <td>${l.产品条码 ?? ''}</td>
        <td>${l.花型中文名称 ?? ''}</td>
        <td>${l.产品规格 ?? ''}</td>
        <td>${l.装箱数量 ?? ''}</td>
        <td>${l.箱号 ?? ''}</td>
        <td>${l.箱数 ?? ''}</td>
        <td>${l.数量 ?? ''}</td>
        <td>${l.单价 ?? ''}</td>
        <td>${l.金额 ?? ''}</td>
      </tr>`).join('')
    const html = `<!DOCTYPE html><html><head><meta charset="utf-8">
      <title>发货单 ${values.发货单号_display ?? ''}</title>
      <style>
        body { font-family: SimSun, serif; font-size: 12px; margin: 20px; }
        h2 { text-align: center; margin-bottom: 8px; }
        .info { display: grid; grid-template-columns: repeat(4,1fr); gap: 4px 16px; margin-bottom: 12px; }
        .info span { white-space: nowrap; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #999; padding: 3px 6px; text-align: center; font-size: 11px; }
        th { background: #f0f0f0; }
        @media print { @page { size: A4 landscape; margin: 10mm; } }
      </style></head><body>
      <h2>发 货 单</h2>
      <div class="info">
        <span>发货单号：${values.发货单号_display ?? ''}</span>
        <span>日期：${values.日期 ? values.日期.format('YYYY-MM-DD') : ''}</span>
        <span>出货日期：${values.出货日期 ? values.出货日期.format('YYYY-MM-DD') : ''}</span>
        <span>出货箱数：${values.出货箱数 ?? ''}</span>
        <span>客户简称：${values.客户简称 ?? ''}</span>
        <span style="grid-column:span 2">客户名称：${values.客户名称 ?? ''}</span>
        <span>品牌：${values.品牌 ?? ''}</span>
        <span style="grid-column:span 4">收货地址：${values.收货地址 ?? ''}</span>
        <span style="grid-column:span 2">商品描述：${values.商品描述 ?? ''}</span>
        <span>业务员：${values.业务员 ?? ''}</span>
        <span>备注：${values.备注 ?? ''}</span>
      </div>
      <table>
        <thead><tr>
          <th>序号</th><th>订单号</th><th>产品条码</th><th>花型名称</th><th>规格</th>
          <th>装箱数</th><th>箱号</th><th>箱数</th><th>数量</th><th>单价</th><th>金额</th>
        </tr></thead>
        <tbody>${lineRows}</tbody>
      </table>
      <script>window.onload=()=>{window.print();window.close()}<\/script>
      </body></html>`
    const w = window.open('', '_blank', 'width=1000,height=700')
    if (w) { w.document.write(html); w.document.close() }
  }

  async function handleSave() {
    const values = await form.validateFields()
    setSaving(true)
    try {
      const fmt = (v: any) => v ? (v as dayjs.Dayjs).format('YYYY-MM-DD') : undefined
      const req = {
        日期: fmt(values.日期),
        客户简称: values.客户简称,
        客户名称: values.客户名称,
        收货地址: values.收货地址,
        品牌: values.品牌,
        业务员: values.业务员,
        出货箱数: values.出货箱数,
        出货日期: fmt(values.出货日期),
        商品描述: values.商品描述,
        部门名称: values.部门名称,
        制单员名称: values.制单员名称,
        备注: values.备注,
        lines: lines.map(({ _key, ...rest }) => rest),
      }
      if (isEdit) {
        await fhdApi.update(billId!, req)
        message.success('发货单已保存')
      } else {
        await fhdApi.create(req)
        message.success('发货单已创建')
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
      render: (_: any, r: LineRow) => <Input size="small" value={r.序号 ?? undefined} onChange={e => updateLine(r._key, '序号', e.target.value)} /> },
    { title: '订单号', dataIndex: '订单号', width: 120,
      render: (_: any, r: LineRow) => <Input size="small" value={r.订单号 ?? undefined} onChange={e => updateLine(r._key, '订单号', e.target.value)} /> },
    { title: '条码', dataIndex: '产品条码', width: 120,
      render: (_: any, r: LineRow) => <Input size="small" value={r.产品条码 ?? undefined} onChange={e => updateLine(r._key, '产品条码', e.target.value)} /> },
    { title: '花型名称', dataIndex: '花型中文名称', width: 140,
      render: (_: any, r: LineRow) => <Input size="small" value={r.花型中文名称 ?? undefined} onChange={e => updateLine(r._key, '花型中文名称', e.target.value)} /> },
    { title: '规格', dataIndex: '产品规格', width: 90,
      render: (_: any, r: LineRow) => <Input size="small" value={r.产品规格 ?? undefined} onChange={e => updateLine(r._key, '产品规格', e.target.value)} /> },
    { title: '装箱数', dataIndex: '装箱数量', width: 75,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.装箱数量} min={0} onChange={v => updateLine(r._key, '装箱数量', v ?? undefined)} /> },
    { title: '箱号', dataIndex: '箱号', width: 70,
      render: (_: any, r: LineRow) => <Input size="small" value={r.箱号 ?? undefined} onChange={e => updateLine(r._key, '箱号', e.target.value)} /> },
    { title: '箱数', dataIndex: '箱数', width: 65,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.箱数} min={0} onChange={v => updateLine(r._key, '箱数', v ?? undefined)} /> },
    { title: '数量', dataIndex: '数量', width: 75,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.数量} min={0} precision={2} onChange={v => updateLine(r._key, '数量', v ?? undefined)} /> },
    { title: '单价', dataIndex: '单价', width: 80,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.单价} min={0} precision={4} onChange={v => updateLine(r._key, '单价', v ?? undefined)} /> },
    { title: '金额', dataIndex: '金额', width: 85,
      render: (_: any, r: LineRow) => <InputNumber size="small" style={{ width: '100%' }} value={r.金额} min={0} precision={2} onChange={v => updateLine(r._key, '金额', v ?? undefined)} /> },
    { title: '', width: 40, fixed: 'right' as const,
      render: (_: any, r: LineRow) => (
        <Popconfirm title="删除此行？" onConfirm={() => removeLine(r._key)} okText="是" cancelText="否">
          <Button size="small" danger icon={<DeleteOutlined />} />
        </Popconfirm>
      ) },
  ]

  return (
    <Drawer
      open={open}
      onClose={onClose}
      title={isEdit ? `编辑发货单` : '新建发货单'}
      width="min(1100px, 96vw)"
      extra={
        <Space>
          {isEdit && (
            <Button icon={<PrinterOutlined />} onClick={handlePrint}>打印</Button>
          )}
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
          <Title level={5} style={{ marginTop: 0 }}>发货单信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="发货单号_display" label="发货单号">
              <Input disabled />
            </Form.Item>
            <Form.Item name="日期" label="日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="出货日期" label="出货日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="出货箱数" label="出货箱数">
              <InputNumber style={{ width: '100%' }} min={0} />
            </Form.Item>
            <Form.Item name="客户简称" label="客户简称">
              <Input />
            </Form.Item>
            <Form.Item name="客户名称" label="客户名称" style={{ gridColumn: 'span 2' }}>
              <Input />
            </Form.Item>
            <Form.Item name="品牌" label="品牌">
              <Input />
            </Form.Item>
            <Form.Item name="收货地址" label="收货地址" style={{ gridColumn: 'span 4' }}>
              <Input />
            </Form.Item>
            <Form.Item name="商品描述" label="商品描述" style={{ gridColumn: 'span 2' }}>
              <Input />
            </Form.Item>
            <Form.Item name="业务员" label="业务员">
              <Input />
            </Form.Item>
            <Form.Item name="部门名称" label="部门">
              <Input />
            </Form.Item>
            <Form.Item name="制单员名称" label="制单员">
              <Input />
            </Form.Item>
            <Form.Item name="备注" label="备注" style={{ gridColumn: 'span 3' }}>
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
            scroll={{ x: 1050 }}
            style={{ marginBottom: 16 }}
          />
        </Form>
      )}
    </Drawer>
  )
}
