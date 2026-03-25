import { useEffect, useState } from 'react'
import {
  Modal, Form, Input, DatePicker, Button, Space,
  Typography, Divider, message, Spin,
} from 'antd'
import dayjs from 'dayjs'
import { gysApi } from '@/api/gys'

const { Title } = Typography

interface Props {
  open: boolean
  itemId: string | null
  onClose: () => void
  onSaved: () => void
}

export default function GysEdit({ open, itemId, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = itemId !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) { form.resetFields(); return }
    setLoading(true)
    gysApi.get(itemId!).then(d => {
      form.setFieldsValue({
        ...d,
        填表日期: d.填表日期 ? dayjs(d.填表日期) : undefined,
      })
    }).catch(() => message.error('加载数据失败'))
      .finally(() => setLoading(false))
  }, [open, itemId])

  async function handleSave() {
    const v = await form.validateFields()
    setSaving(true)
    try {
      const req = {
        ...v,
        填表日期: v.填表日期 ? (v.填表日期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
      }
      if (isEdit) {
        await gysApi.update(itemId!, req)
        message.success('供应商已保存')
      } else {
        await gysApi.create(req)
        message.success('供应商已创建')
      }
      onSaved()
    } catch (e: any) {
      message.error(e.response?.data?.message ?? '保存失败')
    } finally { setSaving(false) }
  }

  return (
    <Modal
      open={open} onCancel={onClose}
      title={isEdit ? '编辑供应商' : '新建供应商'}
      width="min(1000px, 96vw)"
      footer={<Space><Button onClick={onClose}>取消</Button><Button type="primary" loading={saving} onClick={handleSave}>保存</Button></Space>}
      destroyOnClose
    >
      {loading ? (
        <div style={{ display: 'flex', justifyContent: 'center', padding: 60 }}><Spin size="large" /></div>
      ) : (
        <Form form={form} layout="vertical" size="small">
          <Title level={5} style={{ marginTop: 0 }}>基本信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="供应商编号" label="供应商编号"><Input /></Form.Item>
            <Form.Item name="填表日期" label="填表日期"><DatePicker style={{ width: '100%' }} /></Form.Item>
            <Form.Item name="供应商类型" label="供应商类型"><Input /></Form.Item>
            <Form.Item name="首单采购产品" label="首单采购产品"><Input /></Form.Item>
            <Form.Item name="供应商名称" label="供应商名称" style={{ gridColumn: 'span 2' }}><Input /></Form.Item>
            <Form.Item name="供应商地址" label="供应商地址" style={{ gridColumn: 'span 2' }}><Input /></Form.Item>
            <Form.Item name="法人名称" label="法人名称"><Input /></Form.Item>
            <Form.Item name="联系人" label="联系人"><Input /></Form.Item>
            <Form.Item name="联系电话" label="联系电话"><Input /></Form.Item>
            <Form.Item name="业务员名称" label="业务员"><Input /></Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <Title level={5}>企业信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="注册资本额" label="注册资本额"><Input /></Form.Item>
            <Form.Item name="建厂登记日期" label="建厂登记日期"><Input /></Form.Item>
            <Form.Item name="占地面积" label="占地面积"><Input /></Form.Item>
            <Form.Item name="员工人数" label="员工人数"><Input /></Form.Item>
            <Form.Item name="企业固定资产" label="企业固定资产"><Input /></Form.Item>
            <Form.Item name="年销售总额" label="年销售总额"><Input /></Form.Item>
            <Form.Item name="质量认证体系" label="质量认证体系"><Input /></Form.Item>
            <Form.Item name="部门名称" label="部门"><Input /></Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <Title level={5}>银行信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(2, 1fr)', gap: '0 16px' }}>
            <Form.Item name="开户银行" label="开户银行"><Input /></Form.Item>
            <Form.Item name="银行账户" label="银行账户"><Input /></Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <Title level={5}>其他</Title>
          <Form.Item name="质量把控流程" label="质量把控流程"><Input.TextArea rows={2} /></Form.Item>
        </Form>
      )}
    </Modal>
  )
}
