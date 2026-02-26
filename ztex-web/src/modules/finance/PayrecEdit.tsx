import { useEffect, useState } from 'react'
import { Drawer, Form, Input, DatePicker, Button, Space, InputNumber, message, Spin } from 'antd'
import dayjs from 'dayjs'
import { payrecApi } from '@/api/payrec'

interface Props {
  open: boolean
  billNo: string | null
  onClose: () => void
  onSaved: () => void
}

export default function PayrecEdit({ open, billNo, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = billNo !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      payrecApi.nextNo().then(no => form.setFieldValue('付款编号_display', no)).catch(() => {})
      return
    }
    setLoading(true)
    payrecApi.get(billNo!).then(d => {
      form.setFieldsValue({
        付款编号_display: d.付款编号,
        日期: d.日期 ? dayjs(d.日期) : undefined,
        账目类别: d.账目类别,
        订单号: d.订单号,
        凭证号: d.凭证号,
        摘要: d.摘要,
        实际收款人: d.实际收款人,
        结算单位: d.结算单位,
        币别: d.币别,
        金额: d.金额,
        款项类别: d.款项类别,
        付款银行: d.付款银行,
        付款人: d.付款人,
        付款方式: d.付款方式,
        发票号码: d.发票号码,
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
      const req = {
        日期: values.日期 ? (values.日期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        账目类别: values.账目类别 ?? '',
        订单号: values.订单号,
        凭证号: values.凭证号,
        摘要: values.摘要,
        实际收款人: values.实际收款人,
        结算单位: values.结算单位,
        币别: values.币别,
        金额: values.金额,
        款项类别: values.款项类别,
        付款银行: values.付款银行,
        付款人: values.付款人,
        付款方式: values.付款方式,
        发票号码: values.发票号码,
        备注: values.备注,
        部门名称: values.部门名称,
        业务员名称: values.业务员名称,
      }
      if (isEdit) {
        await payrecApi.update(billNo!, req)
        message.success('付款记录已保存')
      } else {
        await payrecApi.create(req)
        message.success('付款记录已创建')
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
      title={isEdit ? `编辑付款记录 ${billNo}` : '新建付款记录'}
      width="min(800px, 96vw)"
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
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(3, 1fr)', gap: '0 16px' }}>
            <Form.Item name="付款编号_display" label="付款编号">
              <Input disabled />
            </Form.Item>
            <Form.Item name="日期" label="日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="账目类别" label="账目类别" rules={[{ required: true, message: '请填写账目类别' }]}>
              <Input />
            </Form.Item>
            <Form.Item name="结算单位" label="结算单位" style={{ gridColumn: 'span 2' }}>
              <Input />
            </Form.Item>
            <Form.Item name="订单号" label="订单号">
              <Input />
            </Form.Item>
            <Form.Item name="摘要" label="摘要" style={{ gridColumn: 'span 3' }}>
              <Input />
            </Form.Item>
            <Form.Item name="金额" label="金额">
              <InputNumber style={{ width: '100%' }} precision={2} />
            </Form.Item>
            <Form.Item name="币别" label="币别">
              <Input placeholder="RMB / USD" />
            </Form.Item>
            <Form.Item name="付款方式" label="付款方式">
              <Input />
            </Form.Item>
            <Form.Item name="款项类别" label="款项类别">
              <Input />
            </Form.Item>
            <Form.Item name="付款银行" label="付款银行">
              <Input />
            </Form.Item>
            <Form.Item name="付款人" label="付款人">
              <Input />
            </Form.Item>
            <Form.Item name="实际收款人" label="实际收款人">
              <Input />
            </Form.Item>
            <Form.Item name="凭证号" label="凭证号">
              <Input />
            </Form.Item>
            <Form.Item name="发票号码" label="发票号码">
              <Input />
            </Form.Item>
            <Form.Item name="业务员名称" label="业务员">
              <Input />
            </Form.Item>
            <Form.Item name="部门名称" label="部门">
              <Input />
            </Form.Item>
            <Form.Item name="备注" label="备注" style={{ gridColumn: 'span 3' }}>
              <Input.TextArea rows={2} />
            </Form.Item>
          </div>
        </Form>
      )}
    </Drawer>
  )
}
