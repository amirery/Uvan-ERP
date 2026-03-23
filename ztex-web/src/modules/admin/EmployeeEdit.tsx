import { useEffect, useState } from 'react'
import {
  Modal, Form, Input, DatePicker, Select, Button, Space,
  InputNumber, Switch, message, Spin,
} from 'antd'
import dayjs from 'dayjs'
import { employeeApi } from '@/api/employee'

interface Props {
  open: boolean
  sysId: string | null
  onClose: () => void
  onSaved: () => void
}

export default function EmployeeEdit({ open, sysId, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const isEdit = sysId !== null

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      form.setFieldValue('启用', true)
      return
    }
    setLoading(true)
    employeeApi.get(sysId!).then(d => {
      form.setFieldsValue({
        编号: d.编号,
        姓名: d.姓名,
        所属公司: d.所属公司,
        所属部门: d.所属部门,
        性别: d.性别,
        身份证号: d.身份证号,
        联系电话: d.联系电话,
        电子邮箱: d.电子邮箱,
        出生年月: d.出生年月 ? dayjs(d.出生年月) : undefined,
        入职日期: d.入职日期 ? dayjs(d.入职日期) : undefined,
        合同到期日期: d.合同到期日期 ? dayjs(d.合同到期日期) : undefined,
        岗位级别: d.岗位级别,
        基本工资: d.基本工资,
        月工资: d.月工资,
        启用: d.启用 ?? true,
      })
    }).catch(() => message.error('加载员工数据失败'))
      .finally(() => setLoading(false))
  }, [open, sysId])

  async function handleSave() {
    const values = await form.validateFields()
    setSaving(true)
    try {
      const req = {
        编号: values.编号,
        姓名: values.姓名,
        所属公司: values.所属公司,
        所属部门: values.所属部门,
        性别: values.性别,
        出生年月: values.出生年月 ? (values.出生年月 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        身份证号: values.身份证号,
        联系电话: values.联系电话,
        电子邮箱: values.电子邮箱,
        入职日期: values.入职日期 ? (values.入职日期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        合同到期日期: values.合同到期日期 ? (values.合同到期日期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        基本工资: values.基本工资,
        月工资: values.月工资,
        岗位级别: values.岗位级别,
        启用: values.启用 ?? true,
      }
      if (isEdit) {
        await employeeApi.update(sysId!, req)
        message.success('员工信息已保存')
      } else {
        await employeeApi.create(req)
        message.success('员工已创建')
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
      title={isEdit ? `编辑员工` : '新建员工'}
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
        <Form form={form} layout="horizontal" size="small" labelCol={{ span: 8 }}>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(2, 1fr)', gap: '0 16px' }}>
            <Form.Item name="编号" label="编号">
              <Input />
            </Form.Item>
            <Form.Item name="姓名" label="姓名">
              <Input />
            </Form.Item>
            <Form.Item name="所属公司" label="所属公司">
              <Input />
            </Form.Item>
            <Form.Item name="所属部门" label="所属部门">
              <Input />
            </Form.Item>
            <Form.Item name="性别" label="性别">
              <Select allowClear>
                <Select.Option value="男">男</Select.Option>
                <Select.Option value="女">女</Select.Option>
              </Select>
            </Form.Item>
            <Form.Item name="身份证号" label="身份证号">
              <Input />
            </Form.Item>
            <Form.Item name="联系电话" label="联系电话">
              <Input />
            </Form.Item>
            <Form.Item name="电子邮箱" label="电子邮箱">
              <Input />
            </Form.Item>
            <Form.Item name="出生年月" label="出生年月">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="入职日期" label="入职日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="合同到期日期" label="合同到期日期">
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="岗位级别" label="岗位级别">
              <Input />
            </Form.Item>
            <Form.Item name="基本工资" label="基本工资">
              <InputNumber style={{ width: '100%' }} min={0} />
            </Form.Item>
            <Form.Item name="月工资" label="月工资">
              <InputNumber style={{ width: '100%' }} min={0} />
            </Form.Item>
            <Form.Item name="启用" label="启用" valuePropName="checked">
              <Switch />
            </Form.Item>
          </div>
        </Form>
      )}
    </Modal>
  )
}
