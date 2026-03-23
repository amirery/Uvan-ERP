import { useEffect, useState } from 'react'
import {
  Modal, Form, Input, DatePicker, Button, Table,
  Typography, Divider, InputNumber, message, Spin, Popconfirm, Space,
} from 'antd'
import { PlusOutlined, DeleteOutlined } from '@ant-design/icons'
import dayjs from 'dayjs'
import { bankhzbApi, type SaveBankhzbLineRequest } from '@/api/bankhzb'

const { Title, Text } = Typography

interface Props {
  open: boolean
  no: string | null
  onClose: () => void
  onSaved: () => void
}

interface LineRow extends SaveBankhzbLineRequest {
  _key: number
}

let keyCounter = 0
const nextKey = () => ++keyCounter

function emptyLine(): LineRow {
  return { _key: nextKey() }
}

export default function BankhzbEdit({ open, no, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [lines, setLines] = useState<LineRow[]>([emptyLine()])
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = no !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      setLines([emptyLine()])
      return
    }
    setLoading(true)
    bankhzbApi.get(no!).then(d => {
      form.setFieldsValue({
        制单日期: d.制单日期 ? dayjs(d.制单日期) : undefined,
        年月: d.年月,
        公司: d.公司,
        业务员名称: d.业务员名称,
        部门名称: d.部门名称,
      })
      setLines(
        (d.lines ?? []).map(l => ({
          _key: nextKey(),
          序号: l.序号 ?? undefined,
          日期: l.日期 ?? undefined,
          凭证编号: l.凭证编号 ?? undefined,
          事项摘要: l.事项摘要 ?? undefined,
          收入: l.收入 ?? undefined,
          支出: l.支出 ?? undefined,
          余额: l.余额 ?? undefined,
        }))
      )
    }).catch(() => message.error('加载数据失败'))
      .finally(() => setLoading(false))
  }, [open, no])

  function updateLine(key: number, field: keyof LineRow, value: any) {
    setLines(prev => prev.map(l => l._key !== key ? l : { ...l, [field]: value }))
  }
  function addLine() { setLines(prev => [...prev, emptyLine()]) }
  function removeLine(key: number) { setLines(prev => prev.filter(l => l._key !== key)) }

  const totalIncome = lines.reduce((s, l) => s + (l.收入 ?? 0), 0)
  const totalExpense = lines.reduce((s, l) => s + (l.支出 ?? 0), 0)

  async function handleSave() {
    const values = await form.validateFields()
    setSaving(true)
    try {
      const req = {
        制单日期: values.制单日期 ? (values.制单日期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        年月: values.年月,
        公司: values.公司,
        部门名称: values.部门名称,
        业务员名称: values.业务员名称,
        lines: lines.map(({ _key, ...rest }) => rest),
      }
      if (isEdit) {
        await bankhzbApi.update(no!, req)
        message.success('对账单已保存')
      } else {
        await bankhzbApi.create(req)
        message.success('对账单已创建')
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
      title: '序号', dataIndex: '序号', width: 60,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.序号 ?? undefined} onChange={e => updateLine(r._key, '序号', e.target.value)} />
      ),
    },
    {
      title: '日期', dataIndex: '日期', width: 110,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.日期 ?? undefined} onChange={e => updateLine(r._key, '日期', e.target.value)} placeholder="YYYY-MM-DD" />
      ),
    },
    {
      title: '凭证编号', dataIndex: '凭证编号', width: 110,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.凭证编号 ?? undefined} onChange={e => updateLine(r._key, '凭证编号', e.target.value)} />
      ),
    },
    {
      title: '事项摘要', dataIndex: '事项摘要', width: 200,
      render: (_: any, r: LineRow) => (
        <Input size="small" value={r.事项摘要 ?? undefined} onChange={e => updateLine(r._key, '事项摘要', e.target.value)} />
      ),
    },
    {
      title: '收入', dataIndex: '收入', width: 100,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.收入} min={0} precision={2} onChange={v => updateLine(r._key, '收入', v ?? undefined)} />
      ),
    },
    {
      title: '支出', dataIndex: '支出', width: 100,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.支出} min={0} precision={2} onChange={v => updateLine(r._key, '支出', v ?? undefined)} />
      ),
    },
    {
      title: '余额', dataIndex: '余额', width: 100,
      render: (_: any, r: LineRow) => (
        <InputNumber size="small" style={{ width: '100%' }} value={r.余额} precision={2} onChange={v => updateLine(r._key, '余额', v ?? undefined)} />
      ),
    },
    {
      title: '', width: 44, fixed: 'right' as const,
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
      title={isEdit ? `编辑对账单 ${no}` : '新建对账单'}
      width={900}
      destroyOnClose
      footer={
        <Space>
          <Button onClick={onClose}>取消</Button>
          <Button type="primary" loading={saving} onClick={handleSave}>保存</Button>
        </Space>
      }
    >
      {loading ? (
        <div style={{ display: 'flex', justifyContent: 'center', padding: 60 }}>
          <Spin size="large" />
        </div>
      ) : (
        <Form form={form} layout="vertical" size="small">
          <Title level={5} style={{ marginTop: 0 }}>对账单信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(3, 1fr)', gap: '0 16px' }}>
            <Form.Item name="制单日期" label="制单日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="年月" label="年月">
              <Input placeholder="202601" />
            </Form.Item>
            <Form.Item name="公司" label="公司">
              <Input />
            </Form.Item>
            <Form.Item name="业务员名称" label="业务员名称">
              <Input />
            </Form.Item>
            <Form.Item name="部门名称" label="部门名称">
              <Input />
            </Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />

          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 8 }}>
            <Title level={5} style={{ margin: 0 }}>明细流水</Title>
            <Button size="small" icon={<PlusOutlined />} onClick={addLine}>添加行</Button>
          </div>

          <Table
            dataSource={lines}
            rowKey="_key"
            columns={lineColumns}
            pagination={false}
            size="small"
            scroll={{ x: 820 }}
            style={{ marginBottom: 8 }}
          />

          <div style={{ display: 'flex', gap: 24, justifyContent: 'flex-end', padding: '6px 8px', background: '#f8fafd', borderRadius: 6 }}>
            <Text>
              收入合计：<Text strong style={{ color: '#16a34a' }}>{totalIncome.toFixed(2)}</Text>
            </Text>
            <Text>
              支出合计：<Text strong style={{ color: '#dc2626' }}>{totalExpense.toFixed(2)}</Text>
            </Text>
          </div>
        </Form>
      )}
    </Modal>
  )
}
