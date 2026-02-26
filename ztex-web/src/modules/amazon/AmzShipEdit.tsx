import { useEffect, useState } from 'react'
import { Drawer, Form, Input, DatePicker, Button, Space, InputNumber, message, Spin } from 'antd'
import dayjs from 'dayjs'
import { amzShipApi } from '@/api/amzShip'

interface Props {
  open: boolean
  uuid: string | null
  onClose: () => void
  onSaved: () => void
}

export default function AmzShipEdit({ open, uuid, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = uuid !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) { form.resetFields(); return }
    setLoading(true)
    amzShipApi.get(uuid!).then(d => {
      form.setFieldsValue({
        发货批次: d.发货批次,
        行号: d.行号,
        出货日期: d.出货日期 ? dayjs(d.出货日期) : undefined,
        fnsku: d.fnsku,
        sku: d.sku,
        品名: d.品名,
        箱数: d.箱数,
        单箱数量: d.单箱数量,
        出货数量: d.出货数量,
        发货人: d.发货人,
        出货详情: d.出货详情,
        备注: d.备注,
      })
    }).catch(() => message.error('加载数据失败'))
      .finally(() => setLoading(false))
  }, [open, uuid])

  async function handleSave() {
    const values = await form.validateFields()
    setSaving(true)
    try {
      const req = {
        发货批次: values.发货批次,
        行号: values.行号,
        出货日期: values.出货日期 ? (values.出货日期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        fnsku: values.fnsku,
        sku: values.sku,
        品名: values.品名,
        箱数: values.箱数,
        单箱数量: values.单箱数量,
        出货数量: values.出货数量,
        发货人: values.发货人,
        出货详情: values.出货详情,
        备注: values.备注,
      }
      if (isEdit) {
        await amzShipApi.update(uuid!, req)
        message.success('发货记录已保存')
      } else {
        await amzShipApi.create(req)
        message.success('发货记录已创建')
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
      title={isEdit ? 'AMZ发货记录详情' : '新建发货记录'}
      width="min(650px, 96vw)"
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
            <Form.Item name="发货批次" label="发货批次">
              <Input />
            </Form.Item>
            <Form.Item name="行号" label="行号">
              <InputNumber style={{ width: '100%' }} min={1} />
            </Form.Item>
            <Form.Item name="出货日期" label="出货日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="发货人" label="发货人">
              <Input />
            </Form.Item>
            <Form.Item name="fnsku" label="FNSKU">
              <Input />
            </Form.Item>
            <Form.Item name="sku" label="SKU">
              <Input />
            </Form.Item>
            <Form.Item name="品名" label="品名" style={{ gridColumn: 'span 2' }}>
              <Input />
            </Form.Item>
            <Form.Item name="箱数" label="箱数">
              <InputNumber style={{ width: '100%' }} min={0} />
            </Form.Item>
            <Form.Item name="单箱数量" label="单箱数量">
              <InputNumber style={{ width: '100%' }} min={0} />
            </Form.Item>
            <Form.Item name="出货数量" label="出货数量">
              <InputNumber style={{ width: '100%' }} min={0} />
            </Form.Item>
            <Form.Item name="出货详情" label="出货详情" style={{ gridColumn: 'span 2' }}>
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
