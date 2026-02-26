import { useEffect, useState } from 'react'
import { Drawer, Form, Input, DatePicker, Button, Space, InputNumber, message, Spin } from 'antd'
import dayjs from 'dayjs'
import { fpApi } from '@/api/fp'

interface Props {
  open: boolean
  billNo: string | null
  onClose: () => void
  onSaved: () => void
}

export default function FpEdit({ open, billNo, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = billNo !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      fpApi.nextNo().then(no => form.setFieldValue('流水号_display', no)).catch(() => {})
      return
    }
    setLoading(true)
    fpApi.get(billNo!).then(d => {
      form.setFieldsValue({
        流水号_display: d.流水号,
        制单日期: d.制单日期 ? dayjs(d.制单日期) : undefined,
        发票号码: d.发票号码,
        开票日期: d.开票日期 ? dayjs(d.开票日期) : undefined,
        客户简称: d.客户简称,
        客户名称: d.客户名称,
        开票品名: d.开票品名,
        税率: d.税率,
        发票金额: d.发票金额,
        开票单位: d.开票单位,
        收票人: d.收票人,
        经办人: d.经办人,
        订单号: d.订单号,
        备注: d.备注,
        部门名称: d.部门名称,
        业务员名称: d.业务员名称,
      })
    }).catch(() => message.error('加载数据失败'))
      .finally(() => setLoading(false))
  }, [open, billNo])

  async function handleSave() {
    const values = await form.validateFields()
    setSaving(true)
    try {
      const fmt = (v: any) => v ? (v as dayjs.Dayjs).format('YYYY-MM-DD') : undefined
      const req = {
        制单日期: fmt(values.制单日期),
        发票号码: values.发票号码 ?? '',
        开票日期: fmt(values.开票日期),
        客户简称: values.客户简称,
        客户名称: values.客户名称,
        开票品名: values.开票品名,
        税率: values.税率,
        发票金额: values.发票金额,
        开票单位: values.开票单位,
        收票人: values.收票人,
        经办人: values.经办人,
        订单号: values.订单号,
        备注: values.备注,
        部门名称: values.部门名称,
        业务员名称: values.业务员名称,
      }
      if (isEdit) {
        await fpApi.update(billNo!, req)
        message.success('发票记录已保存')
      } else {
        await fpApi.create(req)
        message.success('发票记录已创建')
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
      title={isEdit ? `编辑发票记录 ${billNo}` : '新建发票记录'}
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
            <Form.Item name="流水号_display" label="流水号">
              <Input disabled />
            </Form.Item>
            <Form.Item name="制单日期" label="制单日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="发票号码" label="发票号码" rules={[{ required: true, message: '请填写发票号码' }]}>
              <Input />
            </Form.Item>
            <Form.Item name="开票日期" label="开票日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="客户简称" label="客户简称">
              <Input />
            </Form.Item>
            <Form.Item name="客户名称" label="客户名称">
              <Input />
            </Form.Item>
            <Form.Item name="开票品名" label="开票品名">
              <Input />
            </Form.Item>
            <Form.Item name="税率" label="税率(%)">
              <InputNumber style={{ width: '100%' }} min={0} max={100} />
            </Form.Item>
            <Form.Item name="发票金额" label="发票金额">
              <InputNumber style={{ width: '100%' }} precision={2} />
            </Form.Item>
            <Form.Item name="开票单位" label="开票单位">
              <Input />
            </Form.Item>
            <Form.Item name="收票人" label="收票人">
              <Input />
            </Form.Item>
            <Form.Item name="经办人" label="经办人">
              <Input />
            </Form.Item>
            <Form.Item name="订单号" label="订单号">
              <Input />
            </Form.Item>
            <Form.Item name="业务员名称" label="业务员">
              <Input />
            </Form.Item>
            <Form.Item name="部门名称" label="部门">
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
