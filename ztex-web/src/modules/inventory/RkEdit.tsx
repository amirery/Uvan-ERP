import { useEffect, useState } from 'react'
import {
  Drawer, Form, Input, DatePicker, Button, Space, Table,
  Typography, Divider, InputNumber, message, Spin, Popconfirm,
} from 'antd'
import { PlusOutlined, DeleteOutlined } from '@ant-design/icons'
import dayjs from 'dayjs'
import { rkApi, type SaveRkLineRequest } from '@/api/rk'
import ProductSelect from '@/components/base/ProductSelect'
import type { ProductItem } from '@/api/products'

const { Title } = Typography

interface Props {
  open: boolean
  billNo: string | null
  onClose: () => void
  onSaved: () => void
}

interface LineRow extends SaveRkLineRequest {
  _key: number
}

let keyCounter = 0
const nextKey = () => ++keyCounter

function emptyLine(): LineRow {
  return { _key: nextKey() }
}

export default function RkEdit({ open, billNo, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [lines, setLines] = useState<LineRow[]>([emptyLine()])
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = billNo !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      rkApi.nextNo().then(no => form.setFieldValue('入库单号_display', no)).catch(() => {})
      setLines([emptyLine()])
      return
    }
    setLoading(true)
    rkApi.get(billNo!).then(d => {
      form.setFieldsValue({
        入库单号_display: d.入库单号,
        日期: d.日期 ? dayjs(d.日期) : undefined,
        仓库: d.仓库,
        仓库名称: d.仓库名称,
        产品类型: d.产品类型,
        工厂简称: d.工厂简称,
        订单号: d.订单号,
        送货日期: d.送货日期 ? dayjs(d.送货日期) : undefined,
        品名简述: d.品名简述,
        业务员名称: d.业务员名称,
        部门名称: d.部门名称,
      })
      setLines(d.lines.map(l => ({
        _key: nextKey(),
        序号: l.序号,
        产品编号: l.产品编号 ?? undefined,
        产品名称: l.产品名称 ?? undefined,
        产品规格: l.产品规格 ?? undefined,
        颜色: l.颜色 ?? undefined,
        数量: l.数量 ?? undefined,
        次品数量: l.次品数量 ?? undefined,
        数量单位: l.数量单位 ?? undefined,
        匹数: l.匹数 ?? undefined,
        箱数: l.箱数 ?? undefined,
        码尺: l.码尺 ?? undefined,
        含税单价: l.含税单价 ?? undefined,
        含税金额: l.含税金额 ?? undefined,
        工厂简称: l.工厂简称 ?? undefined,
        订单号: l.订单号 ?? undefined,
        工序: l.工序 ?? undefined,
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
      const req = {
        日期: values.日期 ? (values.日期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        仓库: values.仓库,
        仓库名称: values.仓库名称,
        产品类型: values.产品类型,
        工厂简称: values.工厂简称,
        订单号: values.订单号,
        送货日期: values.送货日期 ? (values.送货日期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        品名简述: values.品名简述,
        业务员名称: values.业务员名称,
        部门名称: values.部门名称,
        lines: lines.map(({ _key, ...rest }) => rest),
      }
      if (isEdit) {
        await rkApi.update(billNo!, req)
        message.success('入库单已保存')
      } else {
        await rkApi.create(req)
        message.success('入库单已创建')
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
      title: '产品编号', dataIndex: '产品编号', width: 160,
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
      title: '产品名称', dataIndex: '产品名称', width: 150,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.产品名称 ?? undefined} onChange={e => updateLine(r._key, '产品名称', e.target.value)} />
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
      title: '次品数量', dataIndex: '次品数量', width: 85,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.次品数量} min={0} precision={2}
          onChange={v => updateLine(r._key, '次品数量', v ?? undefined)} />
      ),
    },
    {
      title: '匹数', dataIndex: '匹数', width: 72,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.匹数} min={0}
          onChange={v => updateLine(r._key, '匹数', v ?? undefined)} />
      ),
    },
    {
      title: '单位', dataIndex: '数量单位', width: 60,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.数量单位 ?? undefined} onChange={e => updateLine(r._key, '数量单位', e.target.value)} />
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
    <Drawer
      open={open}
      onClose={onClose}
      title={isEdit ? `编辑入库单 ${billNo}` : '新建入库单'}
      width="min(1100px, 96vw)"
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
          <Title level={5} style={{ marginTop: 0 }}>入库单信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="入库单号_display" label="入库单号">
              <Input disabled />
            </Form.Item>
            <Form.Item name="日期" label="日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="仓库" label="仓库代码">
              <Input />
            </Form.Item>
            <Form.Item name="仓库名称" label="仓库名称">
              <Input />
            </Form.Item>
            <Form.Item name="产品类型" label="产品类型">
              <Input />
            </Form.Item>
            <Form.Item name="工厂简称" label="工厂简称">
              <Input />
            </Form.Item>
            <Form.Item name="订单号" label="订单号">
              <Input />
            </Form.Item>
            <Form.Item name="送货日期" label="送货日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="业务员名称" label="业务员">
              <Input />
            </Form.Item>
            <Form.Item name="部门名称" label="部门">
              <Input />
            </Form.Item>
            <Form.Item name="品名简述" label="品名简述" style={{ gridColumn: 'span 2' }}>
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
            scroll={{ x: 1000 }}
            style={{ marginBottom: 16 }}
          />
        </Form>
      )}
    </Drawer>
  )
}
