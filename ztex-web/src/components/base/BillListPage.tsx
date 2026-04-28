import { useRef, useEffect, useCallback, useMemo, useState } from 'react'
import { useNavigate } from 'react-router-dom'
import { Button, Space, Popconfirm, message, Input, DatePicker, Typography, Flex, Modal, Checkbox, Spin } from 'antd'
import { PlusOutlined, ReloadOutlined, ExportOutlined, EditOutlined, DeleteOutlined, PrinterOutlined, CloseOutlined, SettingOutlined } from '@ant-design/icons'
import { AgGridReact } from 'ag-grid-react'
import type {
  ColDef,
  GridReadyEvent,
  IGetRowsParams,
  GridApi,
  FirstDataRenderedEvent,
  GridSizeChangedEvent,
  ColumnResizedEvent,
} from 'ag-grid-community'
import { themeQuartz } from 'ag-grid-community'
import * as XLSX from 'xlsx'
import { usePermission } from '@/hooks/usePermission'

const ztexTheme = themeQuartz.withParams({
  accentColor: '#5b6fdc',
  backgroundColor: '#f8fafd',
  headerBackgroundColor: '#f4f6fb',
  headerTextColor: '#5f6f88',
  headerFontWeight: 700,
  rowHoverColor: '#f2f5fa',
  selectedRowBackgroundColor: '#e9eef9',
  borderColor: '#e6ebf2',
  fontFamily: '"PingFang SC", "Microsoft YaHei", sans-serif',
  fontSize: 13,
  cellHorizontalPaddingScale: 0.95,
  wrapperBorderRadius: 12,
})

const actionBtn: React.CSSProperties = {
  border: '1px solid #d9e2f1',
  background: '#f2f5fb',
  cursor: 'pointer',
  padding: '3px 6px',
  borderRadius: 6,
  color: '#64748b',
  display: 'inline-flex',
  alignItems: 'center',
  lineHeight: 1,
  fontSize: 13,
  transition: 'all 0.15s',
}

const { RangePicker } = DatePicker

// --- Column layout persistence ---
interface ColumnLayout {
  widths: Record<string, number>
  hidden: string[]
}

function loadColumnLayout(key: string): ColumnLayout | null {
  try {
    const raw = localStorage.getItem(`ztex-col-${key}`)
    return raw ? JSON.parse(raw) : null
  } catch { return null }
}

function saveColumnLayout(key: string, layout: ColumnLayout) {
  localStorage.setItem(`ztex-col-${key}`, JSON.stringify(layout))
}

export interface BillListPageProps<T> {
  title: string
  formName: string

  fetchData: (params: {
    page: number
    pageSize: number
    search?: string
    dateFrom?: string
    dateTo?: string
    sortField?: string
    sortOrder?: 'asc' | 'desc'
    [key: string]: unknown
  }) => Promise<{ items: T[]; total: number }>

  columnDefs: ColDef<T>[]

  onNew?: () => void
  onEdit?: (row: T) => void
  onDelete?: (row: T) => Promise<unknown>
  onPrint?: (row: T) => void
  onExport?: () => void
  onClose?: () => void
  onSelectionChanged?: (row: T | null) => void

  showDateFilter?: boolean
  rowIdField?: keyof T

  extraActions?: React.ReactNode
  extraFilters?: React.ReactNode
  filterKey?: unknown
  layoutKey?: unknown
  noHeader?: boolean
}

export default function BillListPage<T>({
  title,
  formName,
  fetchData,
  columnDefs,
  onNew,
  onEdit,
  onDelete,
  onPrint,
  onExport,
  onClose,
  onSelectionChanged,
  showDateFilter = true,
  rowIdField = 'id' as keyof T,
  extraActions,
  extraFilters,
  filterKey,
  layoutKey,
  noHeader = false,
}: BillListPageProps<T>) {
  const navigate = useNavigate()
  const { canEdit, canDelete, canPrint } = usePermission()
  const gridApiRef = useRef<GridApi | null>(null)

  const searchRef = useRef('')
  const dateRangeRef = useRef<[string, string] | null>(null)
  const sortRef = useRef<{ field?: string; order?: 'asc' | 'desc' }>({})
  const fetchDataRef = useRef(fetchData)
  useEffect(() => { fetchDataRef.current = fetchData }, [fetchData])

  // Column layout state
  const storageKey = formName
  const savedLayout = useRef(loadColumnLayout(storageKey))
  const [hiddenCols, setHiddenCols] = useState<string[]>(savedLayout.current?.hidden ?? [])
  const [colSettingsOpen, setColSettingsOpen] = useState(false)

  const maxColWidth = Math.floor(window.innerWidth / 3)
  const [loading, setLoading] = useState(false)

  const setDatasource = useCallback(() => {
    if (!gridApiRef.current) return
    gridApiRef.current.setGridOption('datasource', {
      getRows: async (params: IGetRowsParams) => {
        const page = Math.floor(params.startRow / 50) + 1
        setLoading(true)
        try {
          const result = await fetchDataRef.current({
            page,
            pageSize: 50,
            search: searchRef.current || undefined,
            dateFrom: dateRangeRef.current?.[0],
            dateTo: dateRangeRef.current?.[1],
            sortField: sortRef.current.field,
            sortOrder: sortRef.current.order,
          })
          params.successCallback(result.items as Record<string, unknown>[], result.total)
        } catch {
          params.failCallback()
        } finally {
          setLoading(false)
        }
      },
    })
  }, [])

  const onGridReady = useCallback((e: GridReadyEvent) => {
    gridApiRef.current = e.api
    setDatasource()
  }, [setDatasource])

  const refresh = useCallback(() => {
    setDatasource()
  }, [setDatasource])

  const handleSortChanged = useCallback(() => {
    const sorted = gridApiRef.current
      ?.getColumnState()
      .filter(s => s.sort != null)
      .sort((a, b) => (a.sortIndex ?? 0) - (b.sortIndex ?? 0))[0]
    sortRef.current = { field: sorted?.colId, order: sorted?.sort as 'asc' | 'desc' | undefined }
    refresh()
  }, [refresh])

  const handleColumnResized = useCallback((e: ColumnResizedEvent) => {
    if (e.finished && e.source === 'uiColumnResized') {
      const layout = loadColumnLayout(storageKey) ?? { widths: {}, hidden: [] }
      const states = gridApiRef.current?.getColumnState() ?? []
      for (const s of states) {
        if (s.colId && s.colId !== '__actions__' && s.width) {
          layout.widths[s.colId] = Math.min(s.width, maxColWidth)
        }
      }
      saveColumnLayout(storageKey, layout)
    }
  }, [storageKey, maxColWidth])

  useEffect(() => {
    if (gridApiRef.current) refresh()
  // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [filterKey])

  const handleDeleteRow = useCallback(async (row: T) => {
    if (!onDelete) return
    try {
      await onDelete(row)
      message.success('删除成功')
      refresh()
    } catch {
      message.error('删除失败')
    }
  }, [onDelete, refresh])

  // --- Default export: fetch all data and export via xlsx ---
  const handleDefaultExport = useCallback(async () => {
    try {
      message.loading({ content: '正在导出...', key: 'export' })
      const result = await fetchDataRef.current({
        page: 1,
        pageSize: 99999,
        search: searchRef.current || undefined,
        dateFrom: dateRangeRef.current?.[0],
        dateTo: dateRangeRef.current?.[1],
      })
      // Build export data from visible columns
      const visibleCols = columnDefs.filter(c => {
        const colId = (c as { colId?: string }).colId ?? (c as { field?: string }).field ?? ''
        return !hiddenCols.includes(colId)
      })
      const data = result.items.map(row => {
        const obj: Record<string, unknown> = {}
        for (const col of visibleCols) {
          const field = (col as { field?: string }).field
          if (!field) continue
          const headerName = col.headerName ?? field
          const val = (row as Record<string, unknown>)[field]
          // Format dates
          if (typeof val === 'string' && /^\d{4}-\d{2}-\d{2}T/.test(val)) {
            obj[headerName] = val.slice(0, 10)
          } else if (typeof val === 'boolean') {
            obj[headerName] = val ? '是' : '否'
          } else {
            obj[headerName] = val ?? ''
          }
        }
        return obj
      })
      const ws = XLSX.utils.json_to_sheet(data)
      const wb = XLSX.utils.book_new()
      XLSX.utils.book_append_sheet(wb, ws, title)
      XLSX.writeFile(wb, `${title}_${new Date().toISOString().slice(0, 10)}.xlsx`)
      message.success({ content: '导出成功', key: 'export' })
    } catch {
      message.error({ content: '导出失败', key: 'export' })
    }
  }, [columnDefs, hiddenCols, title])

  // Permission snapshot for row action column
  const canEditThis = canEdit(formName)
  const canDeleteThis = canDelete(formName)
  const canPrintThis = canPrint(formName)

  // Build final column defs
  const allColumnDefs = useMemo<ColDef<T>[]>(() => {
    const saved = loadColumnLayout(storageKey)

    const visibleCols = columnDefs
      .filter(c => {
        const colId = (c as { colId?: string }).colId ?? (c as { field?: string }).field ?? ''
        return !hiddenCols.includes(colId)
      })
      .map(c => {
        const colId = (c as { colId?: string }).colId ?? (c as { field?: string }).field ?? ''
        const savedWidth = saved?.widths[colId]
        if (savedWidth) {
          return { ...c, width: Math.min(savedWidth, maxColWidth) }
        }
        if (c.width && c.width > maxColWidth) {
          return { ...c, width: maxColWidth }
        }
        return c
      })

    const hasRowActions = (canEditThis && !!onEdit) || (canDeleteThis && !!onDelete) || (canPrintThis && !!onPrint)
    if (!hasRowActions) return visibleCols

    const actionCount = [canEditThis && !!onEdit, canPrintThis && !!onPrint, canDeleteThis && !!onDelete].filter(Boolean).length
    const actionsWidth = Math.max(86, actionCount * 34 + 18)
    const actionsCol: ColDef<T> = {
      headerName: '操作',
      colId: '__actions__',
      width: actionsWidth,
      minWidth: actionsWidth,
      pinned: 'right' as const,
      sortable: false,
      resizable: false,
      suppressMovable: true,
      suppressSizeToFit: true,
      cellRenderer: (p: { data?: T }) => {
        if (!p.data) return null
        const row = p.data
        return (
          <div className="row-actions" style={{ display: 'flex', alignItems: 'center', height: '100%', gap: 0 }}>
            {canEditThis && onEdit && (
              <button style={actionBtn} title="编辑"
                onClick={(e) => { e.stopPropagation(); onEdit(row) }}
                onMouseEnter={e => (e.currentTarget.style.color = '#4f46e5')}
                onMouseLeave={e => (e.currentTarget.style.color = '#64748b')}>
                <EditOutlined />
              </button>
            )}
            {canPrintThis && onPrint && (
              <button style={actionBtn} title="打印"
                onClick={(e) => { e.stopPropagation(); onPrint(row) }}
                onMouseEnter={e => (e.currentTarget.style.color = '#4f46e5')}
                onMouseLeave={e => (e.currentTarget.style.color = '#64748b')}>
                <PrinterOutlined />
              </button>
            )}
            {canDeleteThis && onDelete && (
              <Popconfirm title="确认删除？" onConfirm={() => handleDeleteRow(row)} placement="left">
                <button style={actionBtn} title="删除"
                  onClick={(e) => e.stopPropagation()}
                  onMouseEnter={e => (e.currentTarget.style.color = '#ef4444')}
                  onMouseLeave={e => (e.currentTarget.style.color = '#64748b')}>
                  <DeleteOutlined />
                </button>
              </Popconfirm>
            )}
          </div>
        )
      },
    }
    return [...visibleCols, actionsCol]
  // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [columnDefs, hiddenCols, canEditThis, canDeleteThis, canPrintThis, onEdit, onDelete, onPrint, handleDeleteRow, storageKey, maxColWidth])

  // Column settings options
  const allColOptions = useMemo(() =>
    columnDefs
      .map(c => ({
        colId: (c as { colId?: string }).colId ?? (c as { field?: string }).field ?? '',
        label: c.headerName ?? (c as { field?: string }).field ?? '',
      }))
      .filter(c => c.colId),
  [columnDefs])

  const handleColSettingsSave = (newHidden: string[]) => {
    setHiddenCols(newHidden)
    const layout = loadColumnLayout(storageKey) ?? { widths: {}, hidden: [] }
    layout.hidden = newHidden
    saveColumnLayout(storageKey, layout)
    setColSettingsOpen(false)
  }

  // --- Default close handler ---
  const handleClose = onClose ?? (() => navigate('/dashboard'))

  // Dynamic grid height: measure toolbar and compute remaining space
  const toolbarRef = useRef<HTMLDivElement>(null)
  const [gridHeight, setGridHeight] = useState<number>(500)

  useEffect(() => {
    const compute = () => {
      const toolbarEl = toolbarRef.current
      if (!toolbarEl) return
      const rect = toolbarEl.getBoundingClientRect()
      // grid top = toolbar bottom + 12px gap
      // grid bottom = viewport bottom - 12px content padding bottom - 8px grid padding
      const available = window.innerHeight - rect.bottom - 12 - 12 - 8
      setGridHeight(Math.max(300, available))
    }
    compute()
    window.addEventListener('resize', compute)
    // Recompute after a brief delay to account for layout settling
    const timer = setTimeout(compute, 100)
    return () => { window.removeEventListener('resize', compute); clearTimeout(timer) }
  }, [])

  return (
    <div style={{ display: 'flex', flexDirection: 'column', height: '100%', gap: 6 }}>
      {/* Page Title Header */}
      {!noHeader && (
        <div style={{ flexShrink: 0, padding: '0 2px' }}>
          <Typography.Text style={{ fontSize: 14, fontWeight: 700, color: '#2f3b50' }}>
            {title}
          </Typography.Text>
        </div>
      )}
      {/* Toolbar */}
      <Flex
        ref={toolbarRef}
        wrap="wrap"
        gap={4}
        align="center"
        style={{
          padding: '4px 10px',
          border: '1px solid #e6ebf2',
          borderRadius: 8,
          background: '#f8fafd',
        }}
      >

        <Space wrap size={4}>
          {extraFilters}

          {showDateFilter && (
            <RangePicker
              size="small"
              onChange={(_, strs) => {
                dateRangeRef.current = strs[0] && strs[1] ? [strs[0], strs[1]] : null
                refresh()
              }}
            />
          )}

          <Input.Search
            size="small"
            placeholder="搜索..."
            allowClear
            style={{ width: 180 }}
            onSearch={(v) => {
              searchRef.current = v
              refresh()
            }}
          />
        </Space>

        <div style={{ flex: 1 }} />

        <Space wrap size={4}>
          <Button size="small" icon={<ReloadOutlined />} onClick={refresh}>刷新</Button>

          <Button size="small" type="primary" icon={<PlusOutlined />}
            disabled={!onNew}
            onClick={() => onNew?.()}>新建</Button>

          <Button size="small" icon={<EditOutlined />}
            disabled={!onEdit}
            onClick={() => {
              if (!onEdit) return
              const rows = gridApiRef.current?.getSelectedRows() ?? []
              if (rows.length > 0) onEdit(rows[0] as T)
              else message.warning('请先选择一行数据')
            }}>编辑</Button>

          {onDelete ? (
            <Popconfirm title="确认删除？" onConfirm={() => {
              const rows = gridApiRef.current?.getSelectedRows() ?? []
              if (rows.length > 0) handleDeleteRow(rows[0] as T)
              else message.warning('请先选择一行数据')
            }}>
              <Button size="small" icon={<DeleteOutlined />}>删除</Button>
            </Popconfirm>
          ) : (
            <Button size="small" icon={<DeleteOutlined />} disabled>删除</Button>
          )}

          <Button size="small" icon={<ExportOutlined />}
            onClick={() => (onExport ?? handleDefaultExport)()}>导出</Button>

          <Button size="small" icon={<SettingOutlined />}
            onClick={() => setColSettingsOpen(true)}>列设置</Button>

          <Button size="small" icon={<CloseOutlined />}
            onClick={handleClose}>关闭</Button>

          {extraActions}
        </Space>
      </Flex>

      {/* AG Grid */}
      <div
        className="ztex-grid-modern"
        style={{
          height: gridHeight,
          position: 'relative',
          border: '1px solid #e6ebf2',
          borderRadius: 12,
          background: '#f8fafd',
          padding: 8,
        }}
      >
        {/* Loading indicator */}
        {loading && (
          <div style={{
            position: 'absolute',
            top: '50%',
            left: '50%',
            transform: 'translate(-50%, -50%)',
            zIndex: 10,
            background: 'rgba(255,255,255,0.9)',
            borderRadius: 8,
            padding: '30px 32px',
            boxShadow: '0 2px 12px rgba(0,0,0,0.1)',
          }}>
            <Spin tip="正在查询数据，请稍候..." size="large">
              <div style={{ padding: 45 }} />
            </Spin>
          </div>
        )}
        <div style={{ width: '100%', height: '100%' }}>
          <AgGridReact<T>
            theme={ztexTheme}
            columnDefs={allColumnDefs}
            rowModelType="infinite"
            cacheBlockSize={50}
            pagination={true}
            paginationPageSize={50}
            rowSelection="single"
            onGridReady={onGridReady}
            onFirstDataRendered={(_: FirstDataRenderedEvent) => {}}
            onGridSizeChanged={(_: GridSizeChangedEvent) => {}}
            onSortChanged={handleSortChanged}
            onColumnResized={handleColumnResized}
            onSelectionChanged={() => {
              const rows = gridApiRef.current?.getSelectedRows() ?? []
              onSelectionChanged?.(rows.length > 0 ? rows[0] as T : null)
            }}
            onRowDoubleClicked={(e) => e.data && onEdit?.(e.data)}
            getRowId={(p) => String((p.data as Record<string, unknown>)[rowIdField as string])}
            rowHeight={42}
            headerHeight={40}
            suppressCellFocus={true}
            defaultColDef={{
              resizable: true,
              sortable: true,
              minWidth: 60,
              maxWidth: maxColWidth,
              cellStyle: { color: '#374151' },
            }}
            localeText={{
              page: '页',
              more: '更多',
              to: '至',
              of: '共',
              next: '下一页',
              last: '末页',
              first: '首页',
              previous: '上一页',
              loadingOoo: '正在查询数据，请稍候...',
              noRowsToShow: '暂无数据',
            }}
          />
        </div>
      </div>

      {/* Column settings dialog */}
      <ColumnSettingsModal
        open={colSettingsOpen}
        columns={allColOptions}
        hidden={hiddenCols}
        onOk={handleColSettingsSave}
        onCancel={() => setColSettingsOpen(false)}
      />
    </div>
  )
}

// --- Column settings modal ---
function ColumnSettingsModal({
  open, columns, hidden, onOk, onCancel,
}: {
  open: boolean
  columns: { colId: string; label: string }[]
  hidden: string[]
  onOk: (hidden: string[]) => void
  onCancel: () => void
}) {
  const [checked, setChecked] = useState<Record<string, boolean>>({})

  useEffect(() => {
    if (open) {
      const init: Record<string, boolean> = {}
      for (const c of columns) init[c.colId] = !hidden.includes(c.colId)
      setChecked(init)
    }
  }, [open, columns, hidden])

  return (
    <Modal
      title="列显示设置"
      open={open}
      onOk={() => {
        const newHidden = columns.filter(c => !checked[c.colId]).map(c => c.colId)
        onOk(newHidden)
      }}
      onCancel={onCancel}
      width={400}
    >
      <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: '8px 16px', maxHeight: 400, overflowY: 'auto' }}>
        {columns.map(c => (
          <Checkbox
            key={c.colId}
            checked={checked[c.colId] ?? true}
            onChange={e => setChecked(prev => ({ ...prev, [c.colId]: e.target.checked }))}
          >
            {c.label}
          </Checkbox>
        ))}
      </div>
    </Modal>
  )
}
