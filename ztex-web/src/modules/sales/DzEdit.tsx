import { useEffect, useState } from 'react'
import {
  Modal, Form, Input, DatePicker, Button, Space,
  Typography, Divider, InputNumber, message, Spin, Checkbox, Row, Col,
} from 'antd'
import dayjs from 'dayjs'
import { dzApi } from '@/api/dz'

const { Title } = Typography

interface Props {
  open: boolean
  billNo: string | null
  onClose: () => void
  onSaved: () => void
}

export default function DzEdit({ open, billNo, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = billNo !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      dzApi.nextNo().then(no => form.setFieldValue('发票号_display', no)).catch(() => {})
      return
    }
    setLoading(true)
    dzApi.get(billNo!).then(d => {
      form.setFieldsValue({
        发票号_display: d.发票号,
        合同号: d.合同号,
        总数量: d.总数量,
        总件数: d.总件数,
        总体积: d.总体积,
        总金额: d.总金额,
        总毛重: d.总毛重,
        总净重: d.总净重,
        Fob价: d.Fob价,
        折扣金额: d.折扣金额,
        预付款金额: d.预付款金额,
        换汇率: d.换汇率,
        当天汇率: d.当天汇率,
        结汇日期: d.结汇日期 ? dayjs(d.结汇日期) : undefined,
        结汇金额: d.结汇金额,
        划汇日期: d.划汇日期 ? dayjs(d.划汇日期) : undefined,
        划汇金额: d.划汇金额,
        预计回款日期: d.预计回款日期 ? dayjs(d.预计回款日期) : undefined,
        预计收汇金额: d.预计收汇金额,
        运费金额: d.运费金额,
        运费条款: d.运费条款,
        人民币运费: d.人民币运费,
        保险金额: d.保险金额,
        保费: d.保费,
        费率: d.费率,
        佣金百分比: d.佣金百分比,
        佣金: d.佣金,
        出口退税率: d.出口退税率,
        退税金额: d.退税金额,
        银行费用: d.银行费用,
        销售成本: d.销售成本,
        提单: d.提单,
        发票: d.发票,
        装箱单: d.装箱单,
        保险单: d.保险单,
        质检单: d.质检单,
        Forma: d.Forma,
        一般产地证: d.一般产地证,
        其他单据: d.其他单据,
        单据特殊要求: d.单据特殊要求,
        录入员: d.录入员,
        备注1: d.备注1,
        备注2: d.备注2,
        总备注: d.总备注,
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
        合同号: values.合同号,
        总数量: values.总数量,
        总件数: values.总件数,
        总体积: values.总体积,
        总金额: values.总金额,
        总毛重: values.总毛重,
        总净重: values.总净重,
        Fob价: values.Fob价,
        折扣金额: values.折扣金额,
        预付款金额: values.预付款金额,
        换汇率: values.换汇率,
        当天汇率: values.当天汇率,
        结汇日期: fmt(values.结汇日期),
        结汇金额: values.结汇金额,
        划汇日期: fmt(values.划汇日期),
        划汇金额: values.划汇金额,
        预计回款日期: fmt(values.预计回款日期),
        预计收汇金额: values.预计收汇金额,
        运费金额: values.运费金额,
        运费条款: values.运费条款,
        人民币运费: values.人民币运费,
        保险金额: values.保险金额,
        保费: values.保费,
        费率: values.费率,
        佣金百分比: values.佣金百分比,
        佣金: values.佣金,
        出口退税率: values.出口退税率,
        退税金额: values.退税金额,
        银行费用: values.银行费用,
        销售成本: values.销售成本,
        提单: values.提单,
        发票: values.发票,
        装箱单: values.装箱单,
        保险单: values.保险单,
        质检单: values.质检单,
        Forma: values.Forma,
        一般产地证: values.一般产地证,
        其他单据: values.其他单据,
        单据特殊要求: values.单据特殊要求,
        录入员: values.录入员,
        备注1: values.备注1,
        备注2: values.备注2,
        总备注: values.总备注,
      }
      if (isEdit) {
        await dzApi.update(billNo!, req)
        message.success('单证已保存')
      } else {
        await dzApi.create(req)
        message.success('单证已创建')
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
      title={isEdit ? `编辑单证 ${billNo}` : '新建单证'}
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
            <Form.Item name="发票号_display" label="发票号"><Input disabled /></Form.Item>
            <Form.Item name="合同号" label="合同号"><Input /></Form.Item>
            <Form.Item name="录入员" label="录入员"><Input /></Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <Title level={5}>数量与金额</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="总数量" label="总数量"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="总件数" label="总件数"><InputNumber style={{ width: '100%' }} precision={0} /></Form.Item>
            <Form.Item name="总体积" label="总体积(CBM)"><InputNumber style={{ width: '100%' }} precision={3} /></Form.Item>
            <Form.Item name="总金额" label="总金额"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="总毛重" label="总毛重(KG)"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="总净重" label="总净重(KG)"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="Fob价" label="FOB价"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="折扣金额" label="折扣金额"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="预付款金额" label="预付款金额"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="销售成本" label="销售成本"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <Title level={5}>结汇与运保费</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="换汇率" label="换汇率"><InputNumber style={{ width: '100%' }} precision={4} /></Form.Item>
            <Form.Item name="当天汇率" label="当天汇率"><InputNumber style={{ width: '100%' }} precision={4} /></Form.Item>
            <Form.Item name="结汇日期" label="结汇日期"><DatePicker style={{ width: '100%' }} /></Form.Item>
            <Form.Item name="结汇金额" label="结汇金额"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="划汇日期" label="划汇日期"><DatePicker style={{ width: '100%' }} /></Form.Item>
            <Form.Item name="划汇金额" label="划汇金额"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="预计回款日期" label="预计回款日期"><DatePicker style={{ width: '100%' }} /></Form.Item>
            <Form.Item name="预计收汇金额" label="预计收汇金额"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="运费金额" label="运费金额"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="运费条款" label="运费条款"><Input /></Form.Item>
            <Form.Item name="人民币运费" label="人民币运费"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="保险金额" label="保险金额"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="保费" label="保费"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="费率" label="费率(%)"><InputNumber style={{ width: '100%' }} precision={4} /></Form.Item>
            <Form.Item name="佣金百分比" label="佣金(%)"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="佣金" label="佣金金额"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="出口退税率" label="退税率(%)"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="退税金额" label="退税金额"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
            <Form.Item name="银行费用" label="银行费用"><InputNumber style={{ width: '100%' }} precision={2} /></Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <Title level={5}>单据清单</Title>
          <Row gutter={[16, 8]} style={{ marginBottom: 8 }}>
            <Col><Form.Item name="提单" valuePropName="checked" style={{ margin: 0 }}><Checkbox>提单</Checkbox></Form.Item></Col>
            <Col><Form.Item name="发票" valuePropName="checked" style={{ margin: 0 }}><Checkbox>发票</Checkbox></Form.Item></Col>
            <Col><Form.Item name="装箱单" valuePropName="checked" style={{ margin: 0 }}><Checkbox>装箱单</Checkbox></Form.Item></Col>
            <Col><Form.Item name="保险单" valuePropName="checked" style={{ margin: 0 }}><Checkbox>保险单</Checkbox></Form.Item></Col>
            <Col><Form.Item name="质检单" valuePropName="checked" style={{ margin: 0 }}><Checkbox>质检单</Checkbox></Form.Item></Col>
            <Col><Form.Item name="Forma" valuePropName="checked" style={{ margin: 0 }}><Checkbox>FORMA</Checkbox></Form.Item></Col>
            <Col><Form.Item name="一般产地证" valuePropName="checked" style={{ margin: 0 }}><Checkbox>一般产地证</Checkbox></Form.Item></Col>
          </Row>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(2, 1fr)', gap: '0 16px' }}>
            <Form.Item name="其他单据" label="其他单据"><Input /></Form.Item>
            <Form.Item name="单据特殊要求" label="单据特殊要求"><Input /></Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <Title level={5}>备注</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(2, 1fr)', gap: '0 16px' }}>
            <Form.Item name="备注1" label="备注1"><Input.TextArea rows={2} /></Form.Item>
            <Form.Item name="备注2" label="备注2"><Input.TextArea rows={2} /></Form.Item>
            <Form.Item name="总备注" label="总备注" style={{ gridColumn: 'span 2' }}><Input.TextArea rows={2} /></Form.Item>
          </div>
        </Form>
      )}
    </Modal>
  )
}
