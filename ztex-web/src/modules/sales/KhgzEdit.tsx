import { useEffect, useState } from 'react'
import {
  Modal, Form, Input, DatePicker, Button, Space, Tabs, message, Spin,
} from 'antd'
import dayjs from 'dayjs'
import { khgzApi, type SaveKhgzRequest } from '@/api/khgz'

interface Props {
  open: boolean
  uuid: string | null
  onClose: () => void
  onSaved: () => void
}

export default function KhgzEdit({ open, uuid, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = uuid !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      return
    }
    setLoading(true)
    khgzApi.get(uuid!).then(d => {
      form.setFieldsValue({
        日期: d.日期 ? dayjs(d.日期) : undefined,
        客户简称: d.客户简称,
        客户名称: d.客户名称,
        客户等级: d.客户等级,
        客户国别: d.客户国别,
        来源: d.来源,
        市场: d.市场,
        联系人: d.联系人,
        邮箱: d.邮箱,
        联系方式: d.联系方式,
        公司网站: d.公司网站,
        地址: d.地址,
        开发人: d.开发人,
        业务员名称: d.业务员名称,
        部门名称: d.部门名称,
        成交状态: d.成交状态,
        采购产品: d.采购产品,
        成交订单: d.成交订单,
        成交时间: d.成交时间,
        成交金额: d.成交金额,
        下单周期: d.下单周期,
        跟进情况: d.跟进情况,
        备注: d.备注,
      })
    }).catch(() => message.error('加载数据失败'))
      .finally(() => setLoading(false))
  }, [open, uuid])

  async function handleSave() {
    const values = await form.validateFields()
    setSaving(true)
    try {
      const req: SaveKhgzRequest = {
        日期: values.日期 ? (values.日期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        客户简称: values.客户简称,
        客户名称: values.客户名称,
        客户等级: values.客户等级,
        客户国别: values.客户国别,
        来源: values.来源,
        市场: values.市场,
        联系人: values.联系人,
        邮箱: values.邮箱,
        联系方式: values.联系方式,
        公司网站: values.公司网站,
        地址: values.地址,
        开发人: values.开发人,
        业务员名称: values.业务员名称,
        部门名称: values.部门名称,
        成交状态: values.成交状态,
        采购产品: values.采购产品,
        成交订单: values.成交订单,
        成交时间: values.成交时间,
        成交金额: values.成交金额,
        下单周期: values.下单周期,
        跟进情况: values.跟进情况,
        备注: values.备注,
      }
      if (isEdit) {
        await khgzApi.update(uuid!, req)
        message.success('记录已保存')
      } else {
        await khgzApi.create(req)
        message.success('记录已创建')
      }
      onSaved()
    } catch (e: any) {
      message.error(e.response?.data?.message ?? '保存失败')
    } finally {
      setSaving(false)
    }
  }

  const tabItems = [
    {
      key: 'basic',
      label: '基本信息',
      children: (
        <div style={{ display: 'grid', gridTemplateColumns: 'repeat(2, 1fr)', gap: '0 16px' }}>
          <Form.Item name="日期" label="日期">
            <DatePicker style={{ width: '100%' }} />
          </Form.Item>
          <Form.Item name="客户简称" label="客户简称">
            <Input />
          </Form.Item>
          <Form.Item name="客户名称" label="客户名称" style={{ gridColumn: 'span 2' }}>
            <Input />
          </Form.Item>
          <Form.Item name="客户等级" label="客户等级">
            <Input />
          </Form.Item>
          <Form.Item name="客户国别" label="客户国别">
            <Input />
          </Form.Item>
          <Form.Item name="来源" label="来源">
            <Input />
          </Form.Item>
          <Form.Item name="市场" label="市场">
            <Input />
          </Form.Item>
          <Form.Item name="联系人" label="联系人">
            <Input />
          </Form.Item>
          <Form.Item name="邮箱" label="邮箱">
            <Input />
          </Form.Item>
          <Form.Item name="联系方式" label="联系方式">
            <Input />
          </Form.Item>
          <Form.Item name="公司网站" label="公司网站">
            <Input />
          </Form.Item>
          <Form.Item name="地址" label="地址" style={{ gridColumn: 'span 2' }}>
            <Input />
          </Form.Item>
          <Form.Item name="开发人" label="开发人">
            <Input />
          </Form.Item>
          <Form.Item name="业务员名称" label="业务员名称">
            <Input />
          </Form.Item>
          <Form.Item name="部门名称" label="部门名称">
            <Input />
          </Form.Item>
        </div>
      ),
    },
    {
      key: 'followup',
      label: '跟进信息',
      children: (
        <div style={{ display: 'grid', gridTemplateColumns: 'repeat(2, 1fr)', gap: '0 16px' }}>
          <Form.Item name="成交状态" label="成交状态">
            <Input />
          </Form.Item>
          <Form.Item name="采购产品" label="采购产品">
            <Input />
          </Form.Item>
          <Form.Item name="成交订单" label="成交订单">
            <Input />
          </Form.Item>
          <Form.Item name="成交时间" label="成交时间">
            <Input />
          </Form.Item>
          <Form.Item name="成交金额" label="成交金额">
            <Input />
          </Form.Item>
          <Form.Item name="下单周期" label="下单周期">
            <Input />
          </Form.Item>
          <Form.Item name="跟进情况" label="跟进情况" style={{ gridColumn: 'span 2' }}>
            <Input.TextArea rows={3} />
          </Form.Item>
          <Form.Item name="备注" label="备注" style={{ gridColumn: 'span 2' }}>
            <Input.TextArea rows={3} />
          </Form.Item>
        </div>
      ),
    },
  ]

  return (
    <Modal
      open={open}
      onCancel={onClose}
      title={isEdit ? `编辑客户跟踪 ${uuid}` : '新建客户跟踪'}
      width={760}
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
          <Tabs items={tabItems} />
        </Form>
      )}
    </Modal>
  )
}
