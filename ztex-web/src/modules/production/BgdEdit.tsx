import { useEffect, useRef } from 'react'
import { Modal, Form, Input, DatePicker, InputNumber, message } from 'antd'
import { AgGridReact } from 'ag-grid-react'
import type { ColDef } from 'ag-grid-community'
import dayjs from 'dayjs'
import { bgdApi, type BgdDetailDto, type BgdLineItem, type SaveBgdRequest } from '@/api/bgd'

const lineCols: ColDef<BgdLineItem>[] = [
  { field: '订单号', headerName: '订单号', width: 130 },
  { field: '生产传递单号', headerName: '传递单号', width: 130 },
  { field: '产品编号', headerName: '产品编号', width: 110 },
  { field: '产品名称', headerName: '产品名称', width: 140 },
  { field: '产品规格', headerName: '规格', width: 90 },
  { field: '日期', headerName: '日期', width: 100, valueFormatter: p => p.value ? p.value.slice(0, 10) : '' },
  { field: '员工姓名', headerName: '员工', width: 90 },
  { field: '工序', headerName: '工序', width: 100 },
  { field: '产量', headerName: '产量', width: 80, type: 'numericColumn' },
]

interface Props {
  no: string | null
  open: boolean
  onClose: () => void
  onSaved: () => void
}

export default function BgdEdit({ no, open, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const gridRef = useRef<AgGridReact>(null)

  useEffect(() => {
    if (!open) return
    if (no) {
      bgdApi.get(no).then(d => {
        form.setFieldsValue({
          ...d,
          日期: d.日期 ? dayjs(d.日期) : null,
        })
        gridRef.current?.api?.setGridOption('rowData', d.明细)
      }).catch(() => message.error('加载失败'))
    } else {
      form.resetFields()
      gridRef.current?.api?.setGridOption('rowData', [])
    }
  }, [open, no])

  async function handleOk() {
    const v = await form.validateFields()
    const payload: SaveBgdRequest = {
      ...v,
      日期: v.日期 ? v.日期.format('YYYY-MM-DD') : undefined,
    }
    try {
      if (no) await bgdApi.update(no, payload)
      else await bgdApi.create(payload)
      message.success('已保存')
      onSaved()
      onClose()
    } catch { message.error('保存失败') }
  }

  return (
    <Modal title={no ? `报工单 ${no}` : '新增报工单'} open={open} onCancel={onClose} onOk={handleOk}
      width={900} styles={{ body: { maxHeight: '75vh', overflowY: 'auto' } }}>
      <Form form={form} layout="vertical" size="small">
        <div style={{ display: 'grid', gridTemplateColumns: 'repeat(3, 1fr)', gap: '0 16px' }}>
          <Form.Item name="日期" label="日期"><DatePicker style={{ width: '100%' }} /></Form.Item>
          <Form.Item name="生产部门" label="生产部门"><Input /></Form.Item>
          <Form.Item name="关联订单号" label="关联订单号"><Input /></Form.Item>
          <Form.Item name="报工产品名称" label="产品名称" style={{ gridColumn: 'span 2' }}><Input /></Form.Item>
          <Form.Item name="报工总产量" label="报工总产量"><InputNumber style={{ width: '100%' }} /></Form.Item>
          <Form.Item name="生产人员" label="生产人员"><Input /></Form.Item>
          <Form.Item name="制单人员" label="制单人员"><Input /></Form.Item>
          <Form.Item name="制单部门" label="制单部门"><Input /></Form.Item>
        </div>
      </Form>
      <div style={{ fontWeight: 600, margin: '12px 0 6px', fontSize: 13 }}>产量明细</div>
      <div style={{ height: 220 }}>
        <AgGridReact ref={gridRef} columnDefs={lineCols} rowData={[]}
          domLayout="normal" suppressMovableColumns />
      </div>
    </Modal>
  )
}
