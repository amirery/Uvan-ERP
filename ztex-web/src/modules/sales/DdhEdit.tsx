import { useEffect } from 'react'
import { Modal, Form, Input, DatePicker, Checkbox, InputNumber, Divider, Typography, message } from 'antd'
import dayjs from 'dayjs'
import { ddhApi, type DdhDetailDto, type SaveDdhRequest } from '@/api/ddh'

const { Title } = Typography

interface Props {
  id: number | null
  open: boolean
  onClose: () => void
  onSaved: () => void
}

export default function DdhEdit({ id, open, onClose, onSaved }: Props) {
  const [form] = Form.useForm()

  useEffect(() => {
    if (!open) return
    if (id) {
      ddhApi.get(id).then(d => {
        form.setFieldsValue({
          ...d,
          日期: d.日期 ? dayjs(d.日期) : null,
          下单日期: d.下单日期 ? dayjs(d.下单日期) : null,
          工厂交期: d.工厂交期 ? dayjs(d.工厂交期) : null,
        })
      }).catch(() => message.error('加载失败'))
    } else {
      form.resetFields()
      form.setFieldValue('日期', dayjs())
    }
  }, [open, id])

  async function handleOk() {
    const v = await form.validateFields()
    const payload: SaveDdhRequest = {
      ...v,
      日期: v.日期?.format('YYYY-MM-DD'),
      下单日期: v.下单日期?.format('YYYY-MM-DD'),
      工厂交期: v.工厂交期?.format('YYYY-MM-DD'),
    }
    try {
      if (id) await ddhApi.update(id, payload)
      else await ddhApi.create(payload)
      message.success('已保存')
      onSaved()
      onClose()
    } catch { message.error('保存失败') }
  }

  return (
    <Modal
      title={id ? '编辑订单号' : '申请新订单号'}
      open={open}
      onCancel={onClose}
      onOk={handleOk}
      width={900}
      styles={{ body: { maxHeight: '75vh', overflowY: 'auto' } }}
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
          <Form.Item name="完成" valuePropName="checked" label=" "><Checkbox>已完成</Checkbox></Form.Item>
          <Form.Item name="工厂已完成" valuePropName="checked" label=" "><Checkbox>工厂已完成</Checkbox></Form.Item>
        </div>

        <Divider style={{ margin: '8px 0' }} />
        <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: '0 16px' }}>
          <Form.Item name="订单备注" label="订单备注"><Input.TextArea rows={2} /></Form.Item>
          <Form.Item name="备注" label="备注"><Input.TextArea rows={2} /></Form.Item>
        </div>
      </Form>
    </Modal>
  )
}
