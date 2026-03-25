import { useEffect, useRef, useState } from 'react'
import {
  Modal, Button, Space, Typography, message, Spin,
} from 'antd'
import type { ColDef, GridApi } from 'ag-grid-community'
import { AgGridReact } from 'ag-grid-react'
import { fpfyApi, type SaveFpfyLineRequest } from '@/api/fpfy'

const { Title } = Typography

interface Props {
  open: boolean
  billNo: string | null
  onClose: () => void
  onSaved: () => void
}

const defaultLine = (): SaveFpfyLineRequest => ({
  序号: '', 订单号: '', 货代名称: '', 日期: undefined, 费用名称: '',
  花型颜色: '', 套色: undefined, 套色单价: undefined, 金额: undefined,
  备注: '', 无税金额: undefined, 税率: undefined, 部门名称: '', 业务员名称: '',
})

export default function FpfyEdit({ open, billNo, onClose, onSaved }: Props) {
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const [rows, setRows] = useState<SaveFpfyLineRequest[]>([])
  const gridRef = useRef<GridApi | null>(null)

  const colDefs: ColDef[] = [
    { field: '序号', headerName: '序号', width: 65, editable: true },
    { field: '订单号', headerName: '订单号', width: 120, editable: true },
    { field: '货代名称', headerName: '货代名称', width: 120, editable: true },
    { field: '日期', headerName: '日期', width: 110, editable: true },
    { field: '费用名称', headerName: '费用名称', width: 120, editable: true },
    { field: '花型颜色', headerName: '花型颜色', width: 100, editable: true },
    { field: '套色', headerName: '套色', width: 70, editable: true, type: 'numericColumn' },
    { field: '套色单价', headerName: '套色单价', width: 85, editable: true, type: 'numericColumn' },
    { field: '金额', headerName: '金额', width: 90, editable: true, type: 'numericColumn' },
    { field: '无税金额', headerName: '无税金额', width: 90, editable: true, type: 'numericColumn' },
    { field: '税率', headerName: '税率(%)', width: 80, editable: true, type: 'numericColumn' },
    { field: '部门名称', headerName: '部门', width: 90, editable: true },
    { field: '业务员名称', headerName: '业务员', width: 90, editable: true },
    { field: '备注', headerName: '备注', width: 150, editable: true },
  ]

  useEffect(() => {
    if (!open || !billNo) return
    setLoading(true)
    fpfyApi.get(billNo).then(d => {
      setRows(d.lines.map(l => ({
        序号: l.序号,
        订单号: l.订单号 ?? '',
        货代名称: l.货代名称 ?? '',
        日期: l.日期 ? l.日期.slice(0, 10) : undefined,
        费用名称: l.费用名称 ?? '',
        花型颜色: l.花型颜色 ?? '',
        套色: l.套色 ?? undefined,
        套色单价: l.套色单价 ?? undefined,
        金额: l.金额 ?? undefined,
        备注: l.备注 ?? '',
        无税金额: l.无税金额 ?? undefined,
        税率: l.税率 ?? undefined,
        部门名称: l.部门名称 ?? '',
        业务员名称: l.业务员名称 ?? '',
      })))
    }).catch(() => message.error('加载数据失败'))
      .finally(() => setLoading(false))
  }, [open, billNo])

  function getGridRows(): SaveFpfyLineRequest[] {
    const result: SaveFpfyLineRequest[] = []
    gridRef.current?.forEachNode(node => result.push(node.data))
    return result
  }

  async function handleSave() {
    if (!billNo) return
    setSaving(true)
    try {
      await fpfyApi.save(billNo, { lines: getGridRows().filter(r => r.费用名称) })
      message.success('费用记录已保存')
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
      title={`订单费用 — ${billNo}`}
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
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 6 }}>
            <Title level={5} style={{ margin: 0 }}>费用明细</Title>
            <Space size="small">
              <Button size="small" onClick={() => setRows(r => [...r, defaultLine()])}>添加行</Button>
              <Button size="small" danger onClick={() => {
                const selected = gridRef.current?.getSelectedRows() ?? []
                setRows(r => r.filter(row => !selected.includes(row)))
              }}>删除选中</Button>
            </Space>
          </div>
          <div className="ag-theme-alpine" style={{ height: 400 }}>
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
