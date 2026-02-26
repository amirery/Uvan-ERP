import { useEffect, useState } from 'react'
import {
  Drawer, Form, Input, DatePicker, Button, Space, Table,
  Typography, Divider, InputNumber, message, Spin, Popconfirm,
} from 'antd'
import { PlusOutlined, DeleteOutlined } from '@ant-design/icons'
import dayjs from 'dayjs'
import { gysbjApi, type SaveGysbjLineRequest } from '@/api/gysbj'

const { Title } = Typography

interface Props {
  open: boolean
  billNo: string | null
  onClose: () => void
  onSaved: () => void
}

interface LineRow extends SaveGysbjLineRequest {
  _key: number
}

let keyCounter = 0
const nextKey = () => ++keyCounter

function emptyLine(): LineRow {
  return { _key: nextKey() }
}

export default function GysbjEdit({ open, billNo, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [lines, setLines] = useState<LineRow[]>([emptyLine()])
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = billNo !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      gysbjApi.nextNo().then(no => form.setFieldValue('报价表号_display', no)).catch(() => {})
      setLines([emptyLine()])
      return
    }
    setLoading(true)
    gysbjApi.get(billNo!).then(d => {
      form.setFieldsValue({
        报价表号_display: d.报价表号,
        日期: d.日期 ? dayjs(d.日期) : undefined,
        品名简述: d.品名简述,
        工厂列表: d.工厂列表,
        部门名称: d.部门名称,
        业务员名称: d.业务员名称,
        制单员名称: d.制单员名称,
      })
      setLines(d.lines.map(l => ({
        _key: nextKey(),
        序号: l.序号,
        询价日期: l.询价日期 ?? undefined,
        报价日期: l.报价日期 ?? undefined,
        工厂简称: l.工厂简称 ?? undefined,
        工艺: l.工艺 ?? undefined,
        产品编号: l.产品编号 ?? undefined,
        产品名称: l.产品名称 ?? undefined,
        克重: l.克重 ?? undefined,
        产品规格: l.产品规格 ?? undefined,
        材质: l.材质 ?? undefined,
        门幅: l.门幅 ?? undefined,
        价格: l.价格 ?? undefined,
        业务员: l.业务员 ?? undefined,
        备注: l.备注 ?? undefined,
      })))
    }).catch(() => message.error('加载数据失败'))
      .finally(() => setLoading(false))
  }, [open, billNo])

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
        日期: values.日期 ? (values.日期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        品名简述: values.品名简述,
        工厂列表: values.工厂列表,
        部门名称: values.部门名称,
        业务员名称: values.业务员名称,
        制单员名称: values.制单员名称,
        lines: lines.map(({ _key, ...rest }) => rest),
      }
      if (isEdit) {
        await gysbjApi.update(billNo!, req)
        message.success('报价单已保存')
      } else {
        await gysbjApi.create(req)
        message.success('报价单已创建')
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
      title: '工厂简称', dataIndex: '工厂简称', width: 110,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.工厂简称}
          onChange={e => updateLine(r._key, '工厂简称', e.target.value)} />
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
      title: '材质', dataIndex: '材质', width: 80,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.材质}
          onChange={e => updateLine(r._key, '材质', e.target.value)} />
      ),
    },
    {
      title: '克重', dataIndex: '克重', width: 72,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.克重}
          onChange={e => updateLine(r._key, '克重', e.target.value)} />
      ),
    },
    {
      title: '门幅', dataIndex: '门幅', width: 72,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.门幅}
          onChange={e => updateLine(r._key, '门幅', e.target.value)} />
      ),
    },
    {
      title: '工艺', dataIndex: '工艺', width: 90,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.工艺}
          onChange={e => updateLine(r._key, '工艺', e.target.value)} />
      ),
    },
    {
      title: '价格', dataIndex: '价格', width: 85,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.价格} min={0} precision={4}
          onChange={v => updateLine(r._key, '价格', v ?? undefined)} />
      ),
    },
    {
      title: '报价日期', dataIndex: '报价日期', width: 105,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.报价日期?.slice(0, 10)}
          onChange={e => updateLine(r._key, '报价日期', e.target.value)} />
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
      title={isEdit ? `编辑报价单 ${billNo}` : '新建供应商报价单'}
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
          <Title level={5} style={{ marginTop: 0 }}>报价单信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="报价表号_display" label="报价表号">
              <Input disabled />
            </Form.Item>
            <Form.Item name="日期" label="日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="业务员名称" label="业务员">
              <Input />
            </Form.Item>
            <Form.Item name="制单员名称" label="制单员">
              <Input />
            </Form.Item>
            <Form.Item name="部门名称" label="部门">
              <Input />
            </Form.Item>
            <Form.Item name="工厂列表" label="工厂列表" style={{ gridColumn: 'span 3' }}>
              <Input placeholder="多个工厂用逗号分隔" />
            </Form.Item>
          </div>
          <Form.Item name="品名简述" label="品名简述">
            <Input.TextArea rows={2} />
          </Form.Item>

          <Divider style={{ margin: '8px 0' }} />
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 8 }}>
            <Title level={5} style={{ margin: 0 }}>报价明细</Title>
            <Button size="small" icon={<PlusOutlined />} onClick={addLine}>添加行</Button>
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
