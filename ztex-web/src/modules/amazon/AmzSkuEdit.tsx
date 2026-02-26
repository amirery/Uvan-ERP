import { useEffect, useState } from 'react'
import { Drawer, Form, Input, Button, Space, InputNumber, message, Spin } from 'antd'
import { amzSkuApi } from '@/api/amzSku'

interface Props {
  open: boolean
  fnsku: string | null
  onClose: () => void
  onSaved: () => void
}

export default function AmzSkuEdit({ open, fnsku, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = fnsku !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) { form.resetFields(); return }
    setLoading(true)
    amzSkuApi.get(fnsku!).then(d => {
      form.setFieldsValue({
        fnsku_display: d.fnsku,
        sku: d.sku,
        产品中文名称: d.产品中文名称,
        尺寸: d.尺寸,
        面部颜色: d.面部颜色,
        拼接颜色: d.拼接颜色,
        大扣颜色: d.大扣颜色,
        装箱数: d.装箱数,
        不含税单价: d.不含税单价,
        扣眼数量: d.扣眼数量,
        asin: d.asin,
        sheet名称: d.sheet名称,
        备注: d.备注,
      })
    }).catch(() => message.error('加载数据失败'))
      .finally(() => setLoading(false))
  }, [open, fnsku])

  async function handleSave() {
    const values = await form.validateFields()
    setSaving(true)
    try {
      const req = {
        sku: values.sku,
        产品中文名称: values.产品中文名称,
        尺寸: values.尺寸,
        面部颜色: values.面部颜色,
        拼接颜色: values.拼接颜色,
        大扣颜色: values.大扣颜色,
        装箱数: values.装箱数,
        不含税单价: values.不含税单价,
        扣眼数量: values.扣眼数量,
        asin: values.asin,
        sheet名称: values.sheet名称,
        备注: values.备注,
      }
      if (isEdit) {
        await amzSkuApi.update(fnsku!, req)
        message.success('SKU已保存')
      } else {
        await amzSkuApi.create({ fnsku: values.fnsku_new, ...req })
        message.success('SKU已创建')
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
      title={isEdit ? `编辑SKU: ${fnsku}` : '新建SKU'}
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
            {isEdit ? (
              <Form.Item name="fnsku_display" label="FNSKU">
                <Input disabled />
              </Form.Item>
            ) : (
              <Form.Item name="fnsku_new" label="FNSKU" rules={[{ required: true, message: '请填写FNSKU' }]}>
                <Input />
              </Form.Item>
            )}
            <Form.Item name="sku" label="SKU">
              <Input />
            </Form.Item>
            <Form.Item name="产品中文名称" label="产品名称" style={{ gridColumn: 'span 2' }}>
              <Input />
            </Form.Item>
            <Form.Item name="尺寸" label="尺寸">
              <Input />
            </Form.Item>
            <Form.Item name="asin" label="ASIN">
              <Input />
            </Form.Item>
            <Form.Item name="面部颜色" label="面部颜色">
              <Input />
            </Form.Item>
            <Form.Item name="拼接颜色" label="拼接颜色">
              <Input />
            </Form.Item>
            <Form.Item name="大扣颜色" label="大扣颜色">
              <Input />
            </Form.Item>
            <Form.Item name="扣眼数量" label="扣眼数量">
              <InputNumber style={{ width: '100%' }} min={0} />
            </Form.Item>
            <Form.Item name="装箱数" label="装箱数">
              <InputNumber style={{ width: '100%' }} min={0} />
            </Form.Item>
            <Form.Item name="不含税单价" label="不含税单价">
              <InputNumber style={{ width: '100%' }} min={0} precision={4} />
            </Form.Item>
            <Form.Item name="sheet名称" label="Sheet名称">
              <Input />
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
