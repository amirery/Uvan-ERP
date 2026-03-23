import { useEffect, useState } from 'react'
import { Modal, Form, Input, DatePicker, Button, Space, message, Spin } from 'antd'
import dayjs from 'dayjs'
import { ddpsbApi } from '@/api/ddpsb'

interface Props {
  open: boolean
  no: string | null
  onClose: () => void
  onSaved: () => void
}

export default function DdpsbEdit({ open, no, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = no !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      ddpsbApi.nextNo().then(nextNo => form.setFieldValue('评审号_display', nextNo)).catch(() => {})
      return
    }
    setLoading(true)
    ddpsbApi.get(no!).then(d => {
      form.setFieldsValue({
        评审号_display: d.评审号,
        日期: d.日期 ? dayjs(d.日期) : undefined,
        客户简称: d.客户简称,
        客户订单号: d.客户订单号,
        产品名称: d.产品名称,
        订单数量: d.订单数量,
        评审确认日期: d.评审确认日期 ? dayjs(d.评审确认日期) : undefined,
        客户下单日期: d.客户下单日期 ? dayjs(d.客户下单日期) : undefined,
        客户要货日期: d.客户要货日期 ? dayjs(d.客户要货日期) : undefined,
        Pmc评审交期: d.Pmc评审交期 ? dayjs(d.Pmc评审交期) : undefined,
        Pmc签名: d.Pmc签名,
        业务员名称: d.业务员名称,
        部门名称: d.部门名称,
      })
    }).catch(() => message.error('加载数据失败'))
      .finally(() => setLoading(false))
  }, [open, no])

  async function handleSave() {
    const values = await form.validateFields()
    setSaving(true)
    try {
      const req = {
        日期: values.日期 ? (values.日期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        客户简称: values.客户简称,
        客户订单号: values.客户订单号,
        产品名称: values.产品名称,
        订单数量: values.订单数量,
        评审确认日期: values.评审确认日期 ? (values.评审确认日期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        客户下单日期: values.客户下单日期 ? (values.客户下单日期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        客户要货日期: values.客户要货日期 ? (values.客户要货日期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        Pmc评审交期: values.Pmc评审交期 ? (values.Pmc评审交期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        Pmc签名: values.Pmc签名,
        业务员名称: values.业务员名称,
        部门名称: values.部门名称,
      }
      if (isEdit) {
        await ddpsbApi.update(no!, req)
        message.success('评审表已保存')
      } else {
        await ddpsbApi.create(req)
        message.success('评审表已创建')
      }
      onSaved()
    } catch (e: any) {
      message.error(e.response?.data?.message ?? '保存失败')
    } finally {
      setSaving(false)
    }
  }

  return (
    <Modal
      open={open}
      onCancel={onClose}
      title={isEdit ? `编辑订单评审表 ${no}` : '新建订单评审表'}
      width={700}
      footer={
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
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(2, 1fr)', gap: '0 16px' }}>
            <Form.Item name="评审号_display" label="评审号">
              <Input disabled />
            </Form.Item>
            <Form.Item name="日期" label="日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="客户简称" label="客户简称">
              <Input />
            </Form.Item>
            <Form.Item name="客户订单号" label="客户订单号">
              <Input />
            </Form.Item>
            <Form.Item name="产品名称" label="产品名称" style={{ gridColumn: 'span 2' }}>
              <Input />
            </Form.Item>
            <Form.Item name="订单数量" label="订单数量">
              <Input />
            </Form.Item>
            <Form.Item name="评审确认日期" label="评审确认日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="客户下单日期" label="客户下单日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="客户要货日期" label="客户要货日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="Pmc评审交期" label="PMC评审交期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="Pmc签名" label="PMC签名">
              <Input />
            </Form.Item>
            <Form.Item name="业务员名称" label="业务员名称">
              <Input />
            </Form.Item>
            <Form.Item name="部门名称" label="部门名称">
              <Input />
            </Form.Item>
          </div>
        </Form>
      )}
    </Modal>
  )
}
