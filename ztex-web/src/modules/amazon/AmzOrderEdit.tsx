import { useEffect, useState } from 'react'
import { Drawer, Form, Input, DatePicker, Button, Space, InputNumber, message, Spin } from 'antd'
import dayjs from 'dayjs'
import { amzOrderApi } from '@/api/amzOrder'

interface Props {
  open: boolean
  billId: number | null
  onClose: () => void
  onSaved: () => void
}

export default function AmzOrderEdit({ open, billId, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = billId !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) { form.resetFields(); return }
    setLoading(true)
    amzOrderApi.get(billId!).then(d => {
      form.setFieldsValue({
        订单号: d.订单号,
        序号: d.序号,
        日期: d.日期 ? dayjs(d.日期) : undefined,
        条形码: d.条形码,
        花型中文名称: d.花型中文名称,
        颜色: d.颜色,
        规格: d.规格,
        数量: d.数量,
        单位: d.单位,
        装箱数量: d.装箱数量,
        箱数: d.箱数,
        sku: d.sku,
        装箱明细: d.装箱明细,
        备注: d.备注,
        部门名称: d.部门名称,
        业务员名称: d.业务员名称,
      })
    }).catch(() => message.error('加载数据失败'))
      .finally(() => setLoading(false))
  }, [open, billId])

  async function handleSave() {
    const values = await form.validateFields()
    setSaving(true)
    try {
      const req = {
        订单号: values.订单号,
        序号: values.序号,
        日期: values.日期 ? (values.日期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        条形码: values.条形码,
        花型中文名称: values.花型中文名称,
        颜色: values.颜色,
        规格: values.规格,
        数量: values.数量,
        单位: values.单位,
        装箱数量: values.装箱数量,
        箱数: values.箱数,
        sku: values.sku,
        装箱明细: values.装箱明细,
        备注: values.备注,
        部门名称: values.部门名称,
        业务员名称: values.业务员名称,
      }
      if (isEdit) {
        await amzOrderApi.update(billId!, req)
        message.success('AMZ订单已保存')
      } else {
        await amzOrderApi.create(req)
        message.success('AMZ订单已创建')
      }
      onSaved()
    } catch (e: any) {
      message.error(e.response?.data?.message ?? '保存失败')
    } finally {
      setSaving(false)
    }
  }

  return (
    <Drawer
      open={open}
      onClose={onClose}
      title={isEdit ? 'AMZ订单详情' : '新建AMZ订单'}
      width="min(700px, 96vw)"
      extra={
        <Space>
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
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(2, 1fr)', gap: '0 16px' }}>
            <Form.Item name="订单号" label="订单号">
              <Input />
            </Form.Item>
            <Form.Item name="序号" label="序号">
              <Input />
            </Form.Item>
            <Form.Item name="日期" label="日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="sku" label="SKU">
              <Input />
            </Form.Item>
            <Form.Item name="条形码" label="条形码">
              <Input />
            </Form.Item>
            <Form.Item name="花型中文名称" label="花型名称">
              <Input />
            </Form.Item>
            <Form.Item name="颜色" label="颜色">
              <Input />
            </Form.Item>
            <Form.Item name="规格" label="规格">
              <Input />
            </Form.Item>
            <Form.Item name="数量" label="数量">
              <InputNumber style={{ width: '100%' }} min={0} precision={0} />
            </Form.Item>
            <Form.Item name="单位" label="单位">
              <Input />
            </Form.Item>
            <Form.Item name="装箱数量" label="装箱数量">
              <InputNumber style={{ width: '100%' }} min={0} precision={0} />
            </Form.Item>
            <Form.Item name="箱数" label="箱数">
              <InputNumber style={{ width: '100%' }} min={0} precision={0} />
            </Form.Item>
            <Form.Item name="业务员名称" label="业务员">
              <Input />
            </Form.Item>
            <Form.Item name="部门名称" label="部门">
              <Input />
            </Form.Item>
            <Form.Item name="装箱明细" label="装箱明细" style={{ gridColumn: 'span 2' }}>
              <Input.TextArea rows={2} />
            </Form.Item>
            <Form.Item name="备注" label="备注" style={{ gridColumn: 'span 2' }}>
              <Input.TextArea rows={2} />
            </Form.Item>
          </div>
        </Form>
      )}
    </Drawer>
  )
}
