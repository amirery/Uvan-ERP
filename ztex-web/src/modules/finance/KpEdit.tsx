import { useEffect, useState } from 'react'
import { Drawer, Form, Input, DatePicker, Button, Space, InputNumber, message, Spin } from 'antd'
import dayjs from 'dayjs'
import { kpApi } from '@/api/kp'

interface Props {
  open: boolean
  billNo: string | null
  onClose: () => void
  onSaved: () => void
}

export default function KpEdit({ open, billNo, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = billNo !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      kpApi.nextNo().then(no => form.setFieldValue('单据编号_display', no)).catch(() => {})
      return
    }
    setLoading(true)
    kpApi.get(billNo!).then(d => {
      form.setFieldsValue({
        单据编号_display: d.单据编号,
        日期: d.日期 ? dayjs(d.日期) : undefined,
        结算单位: d.结算单位,
        开票单位: d.开票单位,
        发票号码: d.发票号码,
        开票日期: d.开票日期 ? dayjs(d.开票日期) : undefined,
        开票金额: d.开票金额,
        开票品名: d.开票品名,
        已付款金额: d.已付款金额,
        预付款: d.预付款,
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
        日期: fmt(values.日期),
        结算单位: values.结算单位,
        开票单位: values.开票单位,
        发票号码: values.发票号码,
        开票日期: fmt(values.开票日期),
        开票金额: values.开票金额,
        开票品名: values.开票品名,
        已付款金额: values.已付款金额,
        预付款: values.预付款,
        订单号: values.订单号,
        备注: values.备注,
        部门名称: values.部门名称,
        业务员名称: values.业务员名称,
      }
      if (isEdit) {
        await kpApi.update(billNo!, req)
        message.success('开票记录已保存')
      } else {
        await kpApi.create(req)
        message.success('开票记录已创建')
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
      title={isEdit ? `编辑开票记录 ${billNo}` : '新建开票记录'}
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
            <Form.Item name="单据编号_display" label="单据编号">
              <Input disabled />
            </Form.Item>
            <Form.Item name="日期" label="日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="结算单位" label="结算单位">
              <Input />
            </Form.Item>
            <Form.Item name="开票单位" label="开票单位">
              <Input />
            </Form.Item>
            <Form.Item name="发票号码" label="发票号码">
              <Input />
            </Form.Item>
            <Form.Item name="开票日期" label="开票日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="开票金额" label="开票金额">
              <InputNumber style={{ width: '100%' }} precision={2} />
            </Form.Item>
            <Form.Item name="开票品名" label="开票品名">
              <Input />
            </Form.Item>
            <Form.Item name="已付款金额" label="已付款金额">
              <InputNumber style={{ width: '100%' }} precision={2} />
            </Form.Item>
            <Form.Item name="预付款" label="预付款">
              <InputNumber style={{ width: '100%' }} precision={2} />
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
