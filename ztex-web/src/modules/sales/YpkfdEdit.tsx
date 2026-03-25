import { useEffect, useRef, useState } from 'react'
import {
  Modal, Form, Input, DatePicker, Button, Space,
  Typography, Divider, message, Spin, InputNumber,
} from 'antd'
import dayjs from 'dayjs'
import type { ColDef, GridApi } from 'ag-grid-community'
import { AgGridReact } from 'ag-grid-react'
import { ypkfdApi, type SaveYpkfdLineRequest } from '@/api/ypkfd'

const { Title } = Typography

interface Props {
  open: boolean
  billNo: string | null
  onClose: () => void
  onSaved: () => void
}

const defaultLine = (): SaveYpkfdLineRequest => ({
  序号: '', 业务员: '', 产品编号: '', 产品名称: '', 产品规格: '',
  材质: '', 门幅: '', 工艺: '', 要求完成时间: '', 样品类型: '',
  订单号: '', 定单号: '', 坯布价格: undefined, 客户简称: '', 起订量: '',
  工厂简称: '', 目标开发完成时间: undefined, 样品需要米数: '', 打样制版费: '', 备注: '',
})

export default function YpkfdEdit({ open, billNo, onClose, onSaved }: Props) {
  const [form] = Form.useForm()
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const [rows, setRows] = useState<SaveYpkfdLineRequest[]>([])
  const gridRef = useRef<GridApi | null>(null)
  const isEdit = billNo !== null

  const colDefs: ColDef[] = [
    { field: '序号', headerName: '序号', width: 65, editable: true },
    { field: '业务员', headerName: '业务员', width: 80, editable: true },
    { field: '产品编号', headerName: '产品编号', width: 110, editable: true },
    { field: '产品名称', headerName: '产品名称', width: 150, editable: true },
    { field: '产品规格', headerName: '产品规格', width: 120, editable: true },
    { field: '材质', headerName: '材质', width: 90, editable: true },
    { field: '门幅', headerName: '门幅', width: 80, editable: true },
    { field: '工艺', headerName: '工艺', width: 100, editable: true },
    { field: '要求完成时间', headerName: '要求完成时间', width: 110, editable: true },
    { field: '样品类型', headerName: '样品类型', width: 90, editable: true },
    { field: '订单号', headerName: '订单号', width: 110, editable: true },
    { field: '定单号', headerName: '定单号', width: 110, editable: true },
    { field: '坯布价格', headerName: '坯布价格', width: 90, editable: true, type: 'numericColumn' },
    { field: '客户简称', headerName: '客户简称', width: 100, editable: true },
    { field: '起订量', headerName: '起订量', width: 80, editable: true },
    { field: '工厂简称', headerName: '工厂简称', width: 100, editable: true },
    { field: '样品需要米数', headerName: '需要米数', width: 90, editable: true },
    { field: '打样制版费', headerName: '制版费', width: 90, editable: true },
    { field: '备注', headerName: '备注', width: 150, editable: true },
  ]

  useEffect(() => {
    if (!open) return
    if (!isEdit) {
      form.resetFields()
      setRows([defaultLine()])
      ypkfdApi.nextNo().then(no => form.setFieldValue('开发单号_display', no)).catch(() => {})
      return
    }
    setLoading(true)
    ypkfdApi.get(billNo!).then(d => {
      form.setFieldsValue({
        开发单号_display: d.开发单号,
        日期: d.日期 ? dayjs(d.日期) : undefined,
        品名简述: d.品名简述,
        打样类型: d.打样类型,
        工厂列表: d.工厂列表,
        部门名称: d.部门名称,
        业务员名称: d.业务员名称,
        制单员名称: d.制单员名称,
      })
      setRows(d.lines.map(l => ({
        序号: l.序号,
        业务员: l.业务员 ?? '',
        产品编号: l.产品编号 ?? '',
        产品名称: l.产品名称 ?? '',
        产品规格: l.产品规格 ?? '',
        材质: l.材质 ?? '',
        门幅: l.门幅 ?? '',
        工艺: l.工艺 ?? '',
        要求完成时间: l.要求完成时间 ?? '',
        样品类型: l.样品类型 ?? '',
        订单号: l.订单号 ?? '',
        定单号: l.定单号 ?? '',
        坯布价格: l.坯布价格 ?? undefined,
        客户简称: l.客户简称 ?? '',
        起订量: l.起订量 ?? '',
        工厂简称: l.工厂简称 ?? '',
        目标开发完成时间: l.目标开发完成时间 ?? undefined,
        样品需要米数: l.样品需要米数 ?? '',
        打样制版费: l.打样制版费 ?? '',
        备注: l.备注 ?? '',
      })))
    }).catch(() => message.error('加载数据失败'))
      .finally(() => setLoading(false))
  }, [open, billNo])

  function getGridRows(): SaveYpkfdLineRequest[] {
    const result: SaveYpkfdLineRequest[] = []
    gridRef.current?.forEachNode(node => result.push(node.data))
    return result
  }

  async function handleSave() {
    const values = await form.validateFields()
    setSaving(true)
    try {
      const fmt = (v: any) => v ? (v as dayjs.Dayjs).format('YYYY-MM-DD') : undefined
      const req = {
        日期: fmt(values.日期),
        品名简述: values.品名简述,
        打样类型: values.打样类型,
        工厂列表: values.工厂列表,
        部门名称: values.部门名称,
        业务员名称: values.业务员名称,
        制单员名称: values.制单员名称,
        lines: getGridRows().filter(r => r.产品名称 || r.产品编号),
      }
      if (isEdit) {
        await ypkfdApi.update(billNo!, req)
        message.success('样品开发单已保存')
      } else {
        await ypkfdApi.create(req)
        message.success('样品开发单已创建')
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
      title={isEdit ? `编辑样品开发单 ${billNo}` : '新建样品开发单'}
      width="min(1200px, 96vw)"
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
        <>
          <Form form={form} layout="vertical" size="small">
            <Title level={5} style={{ marginTop: 0 }}>基本信息</Title>
            <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
              <Form.Item name="开发单号_display" label="开发单号"><Input disabled /></Form.Item>
              <Form.Item name="日期" label="日期"><DatePicker style={{ width: '100%' }} /></Form.Item>
              <Form.Item name="打样类型" label="打样类型"><Input /></Form.Item>
              <Form.Item name="品名简述" label="品名简述"><Input /></Form.Item>
              <Form.Item name="部门名称" label="部门"><Input /></Form.Item>
              <Form.Item name="业务员名称" label="业务员"><Input /></Form.Item>
              <Form.Item name="制单员名称" label="制单员"><Input /></Form.Item>
              <Form.Item name="工厂列表" label="工厂列表"><Input /></Form.Item>
            </div>
          </Form>

          <Divider style={{ margin: '8px 0' }} />
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 6 }}>
            <Title level={5} style={{ margin: 0 }}>明细</Title>
            <Space size="small">
              <Button size="small" onClick={() => setRows(r => [...r, defaultLine()])}>添加行</Button>
              <Button size="small" danger onClick={() => {
                const selected = gridRef.current?.getSelectedRows() ?? []
                setRows(r => r.filter(row => !selected.includes(row)))
              }}>删除选中</Button>
            </Space>
          </div>
          <div className="ag-theme-alpine" style={{ height: 320 }}>
            <AgGridReact
              rowData={rows}
              columnDefs={colDefs}
              defaultColDef={{ resizable: true, suppressMovable: true }}
              rowSelection="multiple"
              stopEditingWhenCellsLoseFocus
              onGridReady={e => { gridRef.current = e.api }}
              onCellValueChanged={e => {
                setRows(r => r.map((row, i) => i === e.rowIndex ? { ...row, [e.colDef.field!]: e.newValue } : row))
              }}
            />
          </div>
        </>
      )}
    </Modal>
  )
}
