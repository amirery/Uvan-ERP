import { useEffect, useState } from 'react'
import {
  Modal, Form, Input, Button, Space, Typography, Divider,
  InputNumber, message, Spin,
} from 'antd'
import { wlbmApi } from '@/api/wlbm'

const { Title } = Typography

interface Props {
  open: boolean
  itemId: string | null
  onClose: () => void
  onSaved: () => void
}

export default function WlbmEdit({ open, itemId, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = itemId !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) { form.resetFields(); return }
    setLoading(true)
    wlbmApi.get(itemId!).then(d => {
      form.setFieldsValue({
        物料编码: d.物料编码,
        物料名称: d.物料名称,
        物料类别: d.物料类别,
        单耗: d.单耗,
        物料单位: d.物料单位,
        面料名称: d.面料名称,
        克重: d.克重,
        门幅: d.门幅,
        工序: d.工序,
        颜色: d.颜色,
        花型编号: d.花型编号,
        处理: d.处理,
        辅料大类: d.辅料大类,
        产品规格: d.产品规格,
        外型尺寸: d.外型尺寸,
        材质: d.材质,
        供应商: d.供应商,
        sku: d.sku,
        产品款式: d.产品款式,
        备注: d.备注,
      })
    }).catch(() => message.error('加载数据失败'))
      .finally(() => setLoading(false))
  }, [open, itemId])

  async function handleSave() {
    const values = await form.validateFields()
    setSaving(true)
    try {
      const req = {
        物料编码: values.物料编码,
        物料名称: values.物料名称,
        物料类别: values.物料类别,
        单耗: values.单耗,
        物料单位: values.物料单位,
        面料名称: values.面料名称,
        克重: values.克重,
        门幅: values.门幅,
        工序: values.工序,
        颜色: values.颜色,
        花型编号: values.花型编号,
        处理: values.处理,
        辅料大类: values.辅料大类,
        产品规格: values.产品规格,
        外型尺寸: values.外型尺寸,
        材质: values.材质,
        供应商: values.供应商,
        sku: values.sku,
        产品款式: values.产品款式,
        备注: values.备注,
      }
      if (isEdit) {
        await wlbmApi.update(itemId!, req)
        message.success('物料已保存')
      } else {
        await wlbmApi.create(req)
        message.success('物料已创建')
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
      title={isEdit ? '编辑物料' : '新建物料'}
      width="min(900px, 96vw)"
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
            <Form.Item name="物料编码" label="物料编码"><Input /></Form.Item>
            <Form.Item name="物料名称" label="物料名称"><Input /></Form.Item>
            <Form.Item name="物料类别" label="物料类别"><Input /></Form.Item>
            <Form.Item name="物料单位" label="物料单位"><Input /></Form.Item>
            <Form.Item name="单耗" label="单耗"><InputNumber style={{ width: '100%' }} precision={4} /></Form.Item>
            <Form.Item name="供应商" label="供应商"><Input /></Form.Item>
            <Form.Item name="sku" label="SKU"><Input /></Form.Item>
            <Form.Item name="产品款式" label="产品款式"><Input /></Form.Item>
          </div>

          <Divider style={{ margin: '8px 0' }} />
          <Title level={5}>面料属性</Title>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
            <Form.Item name="面料名称" label="面料名称"><Input /></Form.Item>
            <Form.Item name="克重" label="克重"><Input /></Form.Item>
            <Form.Item name="门幅" label="门幅"><Input /></Form.Item>
            <Form.Item name="工序" label="工序"><Input /></Form.Item>
            <Form.Item name="颜色" label="颜色"><Input /></Form.Item>
            <Form.Item name="花型编号" label="花型编号"><Input /></Form.Item>
            <Form.Item name="处理" label="处理"><Input /></Form.Item>
            <Form.Item name="辅料大类" label="辅料大类"><Input /></Form.Item>
            <Form.Item name="产品规格" label="产品规格"><Input /></Form.Item>
            <Form.Item name="外型尺寸" label="外型尺寸"><Input /></Form.Item>
            <Form.Item name="材质" label="材质"><Input /></Form.Item>
            <Form.Item name="备注" label="备注"><Input /></Form.Item>
          </div>
        </Form>
      )}
    </Modal>
  )
}
