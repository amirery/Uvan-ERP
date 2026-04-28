import { useEffect, useState } from 'react'
import { Form, Input, DatePicker, Checkbox, InputNumber, Divider, Typography, Button, Card, Space, Spin, message } from 'antd'
import { SaveOutlined, CloseOutlined } from '@ant-design/icons'
import dayjs from 'dayjs'
import { ddhApi } from '@/api/ddh'
import type { SaveDdhRequest } from '@/api/ddh'

const { Title } = Typography

interface Props {
  id: number | null
  onSaved: () => void
  onCancel: () => void
}

export default function DdhEdit({ id, onSaved, onCancel }: Props) {
  const [form] = Form.useForm()
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = id !== null

  useEffect(() => {
    if (isEdit) {
      setLoading(true)
      ddhApi.get(id as number).then(d => {
        form.setFieldsValue({
          ...d,
          日期: d.日期 ? dayjs(d.日期) : null,
          下单日期: d.下单日期 ? dayjs(d.下单日期) : null,
          工厂交期: d.工厂交期 ? dayjs(d.工厂交期) : null,
        })
      }).catch(() => message.error('加载失败'))
        .finally(() => setLoading(false))
    } else {
      form.resetFields()
      form.setFieldValue('日期', dayjs())
    }
  }, [id, form, isEdit])

  async function handleSave() {
    const v = await form.validateFields()
    const payload: SaveDdhRequest = {
      ...v,
      日期: v.日期?.format('YYYY-MM-DD'),
      下单日期: v.下单日期?.format('YYYY-MM-DD'),
      工厂交期: v.工厂交期?.format('YYYY-MM-DD'),
    }
    setSaving(true)
    try {
      if (isEdit) await ddhApi.update(id as number, payload)
      else await ddhApi.create(payload)
      message.success('已保存')
      onSaved()
    } catch {
      message.error('保存失败')
    } finally {
      setSaving(false)
    }
  }

  return (
    <Spin spinning={loading}>
      <Card
        title={
          <Title level={5} style={{ margin: 0 }}>
            {isEdit ? '编辑订单号' : '申请新订单号'}
          </Title>
        }
        extra={
          <Space>
            <Button icon={<CloseOutlined />} onClick={onCancel}>取消</Button>
            <Button type="primary" icon={<SaveOutlined />} loading={saving} onClick={handleSave}>保存</Button>
          </Space>
        }
        styles={{ body: { maxHeight: 'calc(100vh - 220px)', overflowY: 'auto' } }}
      >
        <Form form={form} layout="vertical" size="small">
          <Title level={5} style={{ marginTop: 0 }}>基本信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="日期" label="日期"><DatePicker style={{ width: '100%' }} /></Form.Item>
            <Form.Item name="号码类型" label="号码类型"><Input /></Form.Item>
            <Form.Item name="订单来源" label="订单来源"><Input /></Form.Item>
            <Form.Item name="订单状态" label="订单状态"><Input /></Form.Item>
            <Form.Item name="客户订单号" label="客户订单号"><Input /></Form.Item>
            <Form.Item name="客户简称" label="客户简称"><Input /></Form.Item>
            <Form.Item name="客户名称" label="客户名称" style={{ gridColumn: 'span 2' }}><Input /></Form.Item>
            <Form.Item name="产品编号" label="产品编号"><Input /></Form.Item>
            <Form.Item name="产品名称" label="产品名称" style={{ gridColumn: 'span 2' }}><Input /></Form.Item>
            <Form.Item name="数量" label="数量"><Input /></Form.Item>
            <Form.Item name="目的港" label="目的港"><Input /></Form.Item>
            <Form.Item name="船期" label="船期"><Input /></Form.Item>
            <Form.Item name="下单日期" label="下单日期"><DatePicker style={{ width: '100%' }} /></Form.Item>
            <Form.Item name="工厂交期" label="工厂交期"><DatePicker style={{ width: '100%' }} /></Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <Title level={5}>生产 &amp; 人员</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="加工单位" label="加工单位"><Input /></Form.Item>
            <Form.Item name="工厂" label="工厂"><Input /></Form.Item>
            <Form.Item name="操作人" label="操作人"><Input /></Form.Item>
            <Form.Item name="理单人员" label="理单人员"><Input /></Form.Item>
            <Form.Item name="业务员名称" label="业务员"><Input /></Form.Item>
            <Form.Item name="部门名称" label="部门"><Input /></Form.Item>
            <Form.Item name="所属公司" label="所属公司"><Input /></Form.Item>
            <Form.Item name="产品类别" label="产品类别"><Input /></Form.Item>
            <Form.Item name="产品款式" label="产品款式"><Input /></Form.Item>
            <Form.Item name="销售金额" label="销售金额"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="面料情况" label="面料情况"><Input /></Form.Item>
            <Form.Item name="辅料情况" label="辅料情况"><Input /></Form.Item>
            <Form.Item name="完成" valuePropName="checked" label=" "><Checkbox>已完成</Checkbox></Form.Item>
            <Form.Item name="工厂已完成" valuePropName="checked" label=" "><Checkbox>工厂已完成</Checkbox></Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: '0 16px' }}>
            <Form.Item name="订单备注" label="订单备注"><Input.TextArea rows={2} /></Form.Item>
            <Form.Item name="备注" label="备注"><Input.TextArea rows={2} /></Form.Item>
          </div>
        </Form>
      </Card>
    </Spin>
  )
}
