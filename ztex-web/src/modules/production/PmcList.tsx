import { useState } from 'react'
import { Button, Form, DatePicker, InputNumber, Input, Modal, message } from 'antd'
import type { ColDef } from 'ag-grid-community'
import dayjs from 'dayjs'
import BillListPage from '@/components/base/BillListPage'
import { pmcApi, type PmcItem, type SavePmcRequest } from '@/api/pmc'

const PMC_TYPES = ['裁剪', '缝纫', '检验', '包装', '整烫', '其他']

export default function PmcList() {
  const [modalOpen, setModalOpen] = useState(false)
  const [editItem, setEditItem] = useState<PmcItem | null>(null)
  const [form] = Form.useForm()
  const [saving, setSaving] = useState(false)

  const openNew = () => { setEditItem(null); form.resetFields(); setModalOpen(true) }
  const openEdit = (item: PmcItem) => {
    setEditItem(item)
    form.setFieldsValue({
      订单号: item.订单号,
      生产日期: item.生产日期 ? dayjs(item.生产日期) : undefined,
      类型: item.类型,
      生产数量: item.生产数量,
      填报人: item.填报人,
    })
    setModalOpen(true)
  }

  const handleSave = async () => {
    const values = await form.validateFields()
    setSaving(true)
    try {
      const req: SavePmcRequest = {
        订单号: values.订单号,
        生产日期: values.生产日期 ? (values.生产日期 as dayjs.Dayjs).format('YYYY-MM-DD') : undefined,
        类型: values.类型,
        生产数量: values.生产数量,
        填报人: values.填报人,
      }
      if (editItem) {
        await pmcApi.update(editItem.id, req)
        message.success('已保存')
      } else {
        await pmcApi.create(req)
        message.success('已创建')
      }
      setModalOpen(false)
    } catch (e: any) {
      message.error(e.response?.data?.message ?? '保存失败')
    } finally {
      setSaving(false)
    }
  }

  const colDefs: ColDef<PmcItem>[] = [
    { field: 'id', headerName: 'ID', width: 70 },
    { field: '订单号', headerName: '订单号', width: 140 },
    {
      field: '生产日期', headerName: '生产日期', width: 105,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '类型', headerName: '类型', width: 90 },
    {
      field: '生产数量', headerName: '生产数量', width: 90,
      valueFormatter: (p: any) => p.value?.toFixed(2) ?? '',
    },
    { field: '填报人', headerName: '填报人', width: 90 },
    {
      field: '填报时间', headerName: '填报时间', width: 140,
      valueFormatter: (p: any) => p.value ? p.value.slice(0, 16).replace('T', ' ') : '',
    },
  ]

  return (
    <>
      <BillListPage<PmcItem>
        title="PMC生产计划"
        formName="PMC生产计划"
        fetchData={params => pmcApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        layoutKey={modalOpen}
        rowIdField="id"
        onNew={openNew}
        onEdit={row => openEdit(row as unknown as PmcItem)}
        onDelete={row => pmcApi.delete(row.id as number)}
      />

      <Modal
        open={modalOpen}
        title={editItem ? '编辑生产计划' : '新建生产计划'}
        onCancel={() => setModalOpen(false)}
        onOk={handleSave}
        okText="保存"
        cancelText="取消"
        confirmLoading={saving}
        destroyOnClose
      >
        <Form form={form} layout="vertical" size="small" style={{ marginTop: 16 }}>
          <Form.Item name="订单号" label="订单号">
            <Input />
          </Form.Item>
          <Form.Item name="生产日期" label="生产日期">
            <DatePicker style={{ width: '100%' }} />
          </Form.Item>
          <Form.Item name="类型" label="工序类型">
            <Input placeholder={PMC_TYPES.join(' / ')} />
          </Form.Item>
          <Form.Item name="生产数量" label="生产数量">
            <InputNumber style={{ width: '100%' }} min={0} precision={2} />
          </Form.Item>
          <Form.Item name="填报人" label="填报人">
            <Input />
          </Form.Item>
        </Form>
      </Modal>
    </>
  )
}
