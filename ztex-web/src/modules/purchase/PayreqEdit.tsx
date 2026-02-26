import { useEffect, useState } from 'react'
import {
  Drawer, Form, Input, DatePicker, Select, Button, Space,
  Typography, Divider, InputNumber, message, Spin,
} from 'antd'
import dayjs from 'dayjs'
import { payreqApi } from '@/api/payreq'

const { Title } = Typography
const { Option } = Select

interface Props {
  open: boolean
  billNo: string | null
  onClose: () => void
  onSaved: () => void
}

const CURRENCIES = ['RMB', 'USD', 'EUR', 'GBP', 'JPY', 'HKD']
const PAY_MODES = ['银行转账', '现金', '支票', '网银', 'T/T', 'L/C']
const BILL_TYPES = ['货款', '运费', '报销', '预付款', '其他']

export default function PayreqEdit({ open, billNo, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = billNo !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      form.setFieldValue('币别', 'RMB')
      payreqApi.nextNo().then(no => form.setFieldValue('申请单号_display', no)).catch(() => {})
      return
    }
    setLoading(true)
    payreqApi.get(billNo!).then(d => {
      form.setFieldsValue({
        申请单号_display: d.申请单号,
        日期: d.日期 ? dayjs(d.日期) : undefined,
        订单号: d.订单号,
        款项内容: d.款项内容,
        币别: d.币别,
        金额: d.金额,
        申请事由: d.申请事由,
        付款方式: d.付款方式,
        报销凭证: d.报销凭证,
        约定付款期: d.约定付款期 ? dayjs(d.约定付款期) : undefined,
        收款单位: d.收款单位,
        收款银行: d.收款银行,
        收款账号: d.收款账号,
        申请人: d.申请人,
        经办人: d.经办人,
        备注: d.备注,
        部门名称: d.部门名称,
        业务员名称: d.业务员名称,
        类型: d.类型,
        所属公司: d.所属公司,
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
        订单号: values.订单号,
        款项内容: values.款项内容,
        币别: values.币别,
        金额: values.金额,
        申请事由: values.申请事由,
        付款方式: values.付款方式,
        报销凭证: values.报销凭证,
        约定付款期: values.约定付款期
          ? (values.约定付款期 as dayjs.Dayjs).format('YYYY-MM-DD')
          : undefined,
        收款单位: values.收款单位,
        收款银行: values.收款银行,
        收款账号: values.收款账号,
        申请人: values.申请人,
        经办人: values.经办人,
        备注: values.备注,
        部门名称: values.部门名称,
        业务员名称: values.业务员名称,
        类型: values.类型,
        所属公司: values.所属公司,
      }
      if (isEdit) {
        await payreqApi.update(billNo!, req)
        message.success('申请单已保存')
      } else {
        await payreqApi.create(req)
        message.success('申请单已创建')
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
      title={isEdit ? `编辑付款申请单 ${billNo}` : '新建付款申请单'}
      width="min(900px, 96vw)"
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
          <Title level={5} style={{ marginTop: 0 }}>基本信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="申请单号_display" label="申请单号">
              <Input disabled />
            </Form.Item>
            <Form.Item name="日期" label="申请日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="类型" label="款项类型">
              <Select allowClear>
                {BILL_TYPES.map(t => <Option key={t} value={t}>{t}</Option>)}
              </Select>
            </Form.Item>
            <Form.Item name="订单号" label="关联订单号">
              <Input />
            </Form.Item>
          </div>

          <Form.Item name="款项内容" label="款项内容"
            rules={[{ required: true, message: '请填写款项内容' }]}>
            <Input />
          </Form.Item>
          <Form.Item name="申请事由" label="申请事由">
            <Input.TextArea rows={2} />
          </Form.Item>

          <Divider style={{ margin: '8px 0' }} />
          <Title level={5}>付款信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="币别" label="币别">
              <Select allowClear>
                {CURRENCIES.map(c => <Option key={c} value={c}>{c}</Option>)}
              </Select>
            </Form.Item>
            <Form.Item name="金额" label="金额">
              <InputNumber style={{ width: '100%' }} min={0} precision={2} />
            </Form.Item>
            <Form.Item name="付款方式" label="付款方式">
              <Select allowClear>
                {PAY_MODES.map(p => <Option key={p} value={p}>{p}</Option>)}
              </Select>
            </Form.Item>
            <Form.Item name="约定付款期" label="约定付款期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <Title level={5}>收款方信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(3, 1fr)', gap: '0 16px' }}>
            <Form.Item name="收款单位" label="收款单位">
              <Input />
            </Form.Item>
            <Form.Item name="收款银行" label="收款银行">
              <Input />
            </Form.Item>
            <Form.Item name="收款账号" label="收款账号">
              <Input />
            </Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="申请人" label="申请人">
              <Input />
            </Form.Item>
            <Form.Item name="经办人" label="经办人">
              <Input />
            </Form.Item>
            <Form.Item name="业务员名称" label="业务员">
              <Input />
            </Form.Item>
            <Form.Item name="部门名称" label="部门">
              <Input />
            </Form.Item>
            <Form.Item name="所属公司" label="所属公司" style={{ gridColumn: 'span 2' }}>
              <Input />
            </Form.Item>
            <Form.Item name="报销凭证" label="报销凭证" style={{ gridColumn: 'span 2' }}>
              <Input />
            </Form.Item>
          </div>
          <Form.Item name="备注" label="备注">
            <Input.TextArea rows={2} />
          </Form.Item>
        </Form>
      )}
    </Drawer>
  )
}
