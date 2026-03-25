import { useEffect, useState } from 'react'
import {
  Modal, Form, Input, DatePicker, Button, Space,
  Typography, Divider, InputNumber, message, Spin,
} from 'antd'
import dayjs from 'dayjs'
import { jhApi } from '@/api/jh'

const { Title } = Typography

interface Props {
  open: boolean
  billNo: string | null
  onClose: () => void
  onSaved: () => void
}

export default function JhEdit({ open, billNo, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = billNo !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      jhApi.nextNo().then(no => form.setFieldValue('收款编号_display', no)).catch(() => {})
      return
    }
    setLoading(true)
    jhApi.get(billNo!).then(d => {
      form.setFieldsValue({
        收款编号_display: d.收款编号,
        日期: d.日期 ? dayjs(d.日期) : undefined,
        原始单据号: d.原始单据号,
        凭证号: d.凭证号,
        订单号: d.订单号,
        外币币别: d.外币币别,
        外销发票号: d.外销发票号,
        发票金额: d.发票金额,
        外销合同号: d.外销合同号,
        合同金额: d.合同金额,
        客户编号: d.客户编号,
        客户简称: d.客户简称,
        客户名称: d.客户名称,
        收款类型: d.收款类型,
        款项项目: d.款项项目,
        美金金额: d.美金金额,
        扣费: d.扣费,
        美金汇率: d.美金汇率,
        结汇日期: d.结汇日期 ? dayjs(d.结汇日期) : undefined,
        人民币金额: d.人民币金额,
        备注: d.备注,
        业务员编号: d.业务员编号,
        业务员名称: d.业务员名称,
        部门编号: d.部门编号,
        部门名称: d.部门名称,
        录入员: d.录入员,
        收款人: d.收款人,
        收款银行: d.收款银行,
        扣款收入: d.扣款收入,
        补贴收入: d.补贴收入,
        退税金额: d.退税金额,
        收汇差额: d.收汇差额,
        收款特殊说明: d.收款特殊说明,
        客户扣款: d.客户扣款,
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
        原始单据号: values.原始单据号,
        凭证号: values.凭证号,
        订单号: values.订单号,
        外币币别: values.外币币别,
        外销发票号: values.外销发票号,
        发票金额: values.发票金额,
        外销合同号: values.外销合同号,
        合同金额: values.合同金额,
        客户编号: values.客户编号,
        客户简称: values.客户简称,
        客户名称: values.客户名称,
        收款类型: values.收款类型,
        款项项目: values.款项项目,
        美金金额: values.美金金额,
        扣费: values.扣费,
        美金汇率: values.美金汇率,
        结汇日期: fmt(values.结汇日期),
        人民币金额: values.人民币金额,
        备注: values.备注,
        业务员编号: values.业务员编号,
        业务员名称: values.业务员名称,
        部门编号: values.部门编号,
        部门名称: values.部门名称,
        录入员: values.录入员,
        收款人: values.收款人,
        收款银行: values.收款银行,
        扣款收入: values.扣款收入,
        补贴收入: values.补贴收入,
        退税金额: values.退税金额,
        收汇差额: values.收汇差额,
        收款特殊说明: values.收款特殊说明,
        客户扣款: values.客户扣款,
      }
      if (isEdit) {
        await jhApi.update(billNo!, req)
        message.success('结汇记录已保存')
      } else {
        await jhApi.create(req)
        message.success('结汇记录已创建')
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
      title={isEdit ? `编辑结汇记录 ${billNo}` : '新建结汇记录'}
      width="min(1100px, 96vw)"
      footer={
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
          <Title level={5} style={{ marginTop: 0 }}>基本信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="收款编号_display" label="收款编号"><Input disabled /></Form.Item>
            <Form.Item name="日期" label="日期"><DatePicker style={{ width: '100%' }} /></Form.Item>
            <Form.Item name="原始单据号" label="原始单据号"><Input /></Form.Item>
            <Form.Item name="凭证号" label="凭证号"><Input /></Form.Item>
            <Form.Item name="外销发票号" label="外销发票号"><Input /></Form.Item>
            <Form.Item name="外销合同号" label="外销合同号"><Input /></Form.Item>
            <Form.Item name="订单号" label="订单号"><Input /></Form.Item>
            <Form.Item name="外币币别" label="外币币别"><Input /></Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <Title level={5}>客户信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="客户编号" label="客户编号"><Input /></Form.Item>
            <Form.Item name="客户简称" label="客户简称"><Input /></Form.Item>
            <Form.Item name="客户名称" label="客户名称" style={{ gridColumn: 'span 2' }}><Input /></Form.Item>
            <Form.Item name="收款类型" label="收款类型"><Input /></Form.Item>
            <Form.Item name="款项项目" label="款项项目"><Input /></Form.Item>
            <Form.Item name="收款人" label="收款人"><Input /></Form.Item>
            <Form.Item name="收款银行" label="收款银行"><Input /></Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <Title level={5}>金额与汇率</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="发票金额" label="发票金额"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="合同金额" label="合同金额"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="美金金额" label="美金金额"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="扣费" label="扣费"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="美金汇率" label="美金汇率"><InputNumber style={{ width: '100%' }} precision={4} /></Form.Item>
            <Form.Item name="结汇日期" label="结汇日期"><DatePicker style={{ width: '100%' }} /></Form.Item>
            <Form.Item name="人民币金额" label="人民币金额"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="收汇差额" label="收汇差额"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="扣款收入" label="扣款收入"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="补贴收入" label="补贴收入"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="退税金额" label="退税金额"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="客户扣款" label="客户扣款"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <Title level={5}>其他信息</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="业务员编号" label="业务员编号"><Input /></Form.Item>
            <Form.Item name="业务员名称" label="业务员名称"><Input /></Form.Item>
            <Form.Item name="部门编号" label="部门编号"><Input /></Form.Item>
            <Form.Item name="部门名称" label="部门名称"><Input /></Form.Item>
            <Form.Item name="录入员" label="录入员"><Input /></Form.Item>
            <Form.Item name="收款特殊说明" label="收款特殊说明" style={{ gridColumn: 'span 3' }}><Input /></Form.Item>
            <Form.Item name="备注" label="备注" style={{ gridColumn: 'span 4' }}><Input.TextArea rows={2} /></Form.Item>
          </div>
        </Form>
      )}
    </Modal>
  )
}
