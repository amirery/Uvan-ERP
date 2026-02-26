import { useEffect, useState } from 'react'
import {
  Drawer, Form, Input, DatePicker, Button, Space, Table,
  Typography, Divider, message, Spin, Popconfirm,
} from 'antd'
import { PlusOutlined, DeleteOutlined } from '@ant-design/icons'
import dayjs from 'dayjs'
import { cgsqApi, type SaveCgsqLineRequest } from '@/api/cgsq'
import type { ProductItem } from '@/api/products'
import ProductSelect from '@/components/base/ProductSelect'

const { Title } = Typography

interface Props {
  open: boolean
  uuid: string | null
  onClose: () => void
  onSaved: () => void
}

interface LineRow extends SaveCgsqLineRequest {
  _key: number
}

let keyCounter = 0
const nextKey = () => ++keyCounter

function emptyLine(): LineRow {
  return { _key: nextKey() }
}

export default function CgsqEdit({ open, uuid, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [lines, setLines] = useState<LineRow[]>([emptyLine()])
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = uuid !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      setLines([emptyLine()])
      return
    }
    setLoading(true)
    cgsqApi.get(uuid!).then(d => {
      form.setFieldsValue({
        申请日期: d.申请日期 ? dayjs(d.申请日期) : undefined,
        申请部门: d.申请部门,
        申请人: d.申请人,
        采购完成时间: d.采购完成时间,
        订单号: d.订单号,
        客户简称: d.客户简称,
        业务员名称: d.业务员名称,
        部门名称: d.部门名称,
      })
      setLines(d.lines.map(l => ({
        _key: nextKey(),
        序号: l.序号,
        产品编号: l.产品编号 ?? undefined,
        产品名称: l.产品名称 ?? undefined,
        产品规格: l.产品规格 ?? undefined,
        数量: l.数量 ?? undefined,
        备注: l.备注 ?? undefined,
      })))
    }).catch(() => message.error('加载数据失败'))
      .finally(() => setLoading(false))
  }, [open, uuid])

  function updateLine(key: number, field: keyof LineRow, value: any) {
    setLines(prev => prev.map(l =>
      l._key !== key ? l : { ...l, [field]: value }
    ))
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
        申请日期: values.申请日期 ? (values.申请日期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        申请部门: values.申请部门,
        申请人: values.申请人,
        采购完成时间: values.采购完成时间,
        订单号: values.订单号,
        客户简称: values.客户简称,
        业务员名称: values.业务员名称,
        部门名称: values.部门名称,
        lines: lines.map(({ _key, ...rest }) => rest),
      }
      if (isEdit) {
        await cgsqApi.update(uuid!, req)
        message.success('申请已保存')
      } else {
        await cgsqApi.create(req)
        message.success('申请已创建')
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
      title: '产品编号', dataIndex: '产品编号', width: 170,
      render: (_: any, r: LineRow) => (
        <ProductSelect
          value={r.产品编号}
          onChange={(val: string, item?: ProductItem) => {
            updateLine(r._key, '产品编号', val)
            if (item?.productName) updateLine(r._key, '产品名称', item.productName)
            if (item?.spec) updateLine(r._key, '产品规格', item.spec)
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
      title: '规格', dataIndex: '产品规格', width: 120,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.产品规格}
          onChange={e => updateLine(r._key, '产品规格', e.target.value)} />
      ),
    },
    {
      title: '数量', dataIndex: '数量', width: 90,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.数量}
          onChange={e => updateLine(r._key, '数量', e.target.value)} />
      ),
    },
    {
      title: '备注', dataIndex: '备注', width: 150,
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
      title={isEdit ? '编辑采购申请' : '新建采购申请'}
      width="min(1000px, 96vw)"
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
          <Title level={5} style={{ marginTop: 0 }}>申请信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="申请日期" label="申请日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="申请部门" label="申请部门">
              <Input />
            </Form.Item>
            <Form.Item name="部门名称" label="部门名称">
              <Input />
            </Form.Item>
            <Form.Item name="申请人" label="申请人">
              <Input />
            </Form.Item>
            <Form.Item name="订单号" label="订单号">
              <Input />
            </Form.Item>
            <Form.Item name="客户简称" label="客户简称">
              <Input />
            </Form.Item>
            <Form.Item name="业务员名称" label="业务员">
              <Input />
            </Form.Item>
            <Form.Item name="采购完成时间" label="采购完成时间">
              <Input placeholder="如：3个工作日" />
            </Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 8 }}>
            <Title level={5} style={{ margin: 0 }}>采购明细</Title>
            <Button size="small" icon={<PlusOutlined />} onClick={addLine}>添加行</Button>
          </div>

          <Table
            dataSource={lines}
            rowKey="_key"
            columns={lineColumns}
            pagination={false}
            size="small"
            scroll={{ x: 800 }}
            style={{ marginBottom: 16 }}
          />
        </Form>
      )}
    </Drawer>
  )
}
