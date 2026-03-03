import { useRef, useEffect, useCallback, useMemo } from 'react'
import { Button, Space, Popconfirm, message, Input, DatePicker, Typography, Flex } from 'antd'
import { PlusOutlined, ReloadOutlined, ExportOutlined, EditOutlined, DeleteOutlined, PrinterOutlined } from '@ant-design/icons'
import { AgGridReact } from 'ag-grid-react'
import type {
  ColDef,
  GridReadyEvent,
  IGetRowsParams,
  GridApi,
  FirstDataRenderedEvent,
  GridSizeChangedEvent,
} from 'ag-grid-community'
import { themeQuartz } from 'ag-grid-community'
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

// Row action button style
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
  onDelete?: (row: T) => Promise<void>
  onPrint?: (row: T) => void
  onExport?: () => void

  showDateFilter?: boolean
  rowIdField?: keyof T

  extraActions?: React.ReactNode
  extraFilters?: React.ReactNode
  filterKey?: unknown
  layoutKey?: unknown
}

export default function BillListPage<T extends Record<string, unknown>>({
  title,
  formName,
  fetchData,
  columnDefs,
  onNew,
  onEdit,
  onDelete,
  onPrint,
  onExport,
  showDateFilter = true,
  rowIdField = 'id' as keyof T,
  extraActions,
  extraFilters,
  filterKey,
  layoutKey,
}: BillListPageProps<T>) {
  const { canCreate, canEdit, canDelete, canPrint, canExport } = usePermission()
  const gridApiRef = useRef<GridApi | null>(null)

  const searchRef = useRef('')
  const dateRangeRef = useRef<[string, string] | null>(null)
  const fetchDataRef = useRef(fetchData)
  useEffect(() => { fetchDataRef.current = fetchData }, [fetchData])

  const setDatasource = useCallback(() => {
    if (!gridApiRef.current) return
    gridApiRef.current.setGridOption('datasource', {
      getRows: async (params: IGetRowsParams) => {
        const page = Math.floor(params.startRow / 50) + 1
        const rawSortModel = (params as unknown as { sortModel?: Array<{ colId?: string; sort?: 'asc' | 'desc' }> }).sortModel
        const firstSort = Array.isArray(rawSortModel) && rawSortModel.length > 0 ? rawSortModel[0] : undefined
        const sortField = firstSort?.colId
        const sortOrder = firstSort?.sort
        try {
          const result = await fetchDataRef.current({
            page,
            pageSize: 50,
            search: searchRef.current || undefined,
            dateFrom: dateRangeRef.current?.[0],
            dateTo: dateRangeRef.current?.[1],
            sortField,
            sortOrder,
          })
          let items = result.items as Record<string, unknown>[]
          // Fallback sorting for APIs that do not yet support sort parameters.
          if (sortField && (sortOrder === 'asc' || sortOrder === 'desc')) {
            const direction = sortOrder === 'asc' ? 1 : -1
            items = [...items].sort((a, b) => {
              const av = a?.[sortField]
              const bv = b?.[sortField]
              if (av == null && bv == null) return 0
              if (av == null) return 1
              if (bv == null) return -1
              if (typeof av === 'number' && typeof bv === 'number') return (av - bv) * direction
              return String(av).localeCompare(String(bv), 'zh-CN', { numeric: true, sensitivity: 'base' }) * direction
            })
          }
          params.successCallback(items, result.total)
        } catch {
          params.failCallback()
        }
      },
    })
  }, [])

  const onGridReady = useCallback((e: GridReadyEvent) => {
    gridApiRef.current = e.api
    setDatasource()
    requestAnimationFrame(() => {
      e.api.sizeColumnsToFit()
    })
  }, [setDatasource])

  const fitColumns = useCallback(() => {
    if (!gridApiRef.current) return
    requestAnimationFrame(() => {
      gridApiRef.current?.sizeColumnsToFit()
    })
  }, [])

  const refresh = useCallback(() => {
    gridApiRef.current?.refreshInfiniteCache()
  }, [])

  useEffect(() => {
    if (gridApiRef.current) refresh()
  // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [filterKey])

  useEffect(() => {
    if (!gridApiRef.current) return
    fitColumns()
  // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [layoutKey])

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

  // Permission snapshot to avoid hook usage inside cellRenderer closures
  const canEditThis = canEdit(formName)
  const canDeleteThis = canDelete(formName)
  const canPrintThis = canPrint(formName)

  // Inject row action column dynamically
  const allColumnDefs = useMemo<ColDef<T>[]>(() => {
    const hasRowActions = (canEditThis && !!onEdit) || (canDeleteThis && !!onDelete) || (canPrintThis && !!onPrint)
    if (!hasRowActions) return columnDefs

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
              <button
                style={actionBtn}
                title="编辑"
                onClick={(e) => { e.stopPropagation(); onEdit(row) }}
                onMouseEnter={e => (e.currentTarget.style.color = '#4f46e5')}
                onMouseLeave={e => (e.currentTarget.style.color = '#64748b')}
              >
                <EditOutlined />
              </button>
            )}
            {canPrintThis && onPrint && (
              <button
                style={actionBtn}
                title="打印"
                onClick={(e) => { e.stopPropagation(); onPrint(row) }}
                onMouseEnter={e => (e.currentTarget.style.color = '#4f46e5')}
                onMouseLeave={e => (e.currentTarget.style.color = '#64748b')}
              >
                <PrinterOutlined />
              </button>
            )}
            {canDeleteThis && onDelete && (
              <Popconfirm
                title="Confirm delete?"
                onConfirm={() => handleDeleteRow(row)}
                placement="left"
              >
                <button
                  style={actionBtn}
                title="删除"
                  onClick={(e) => e.stopPropagation()}
                  onMouseEnter={e => (e.currentTarget.style.color = '#ef4444')}
                  onMouseLeave={e => (e.currentTarget.style.color = '#64748b')}
                >
                  <DeleteOutlined />
                </button>
              </Popconfirm>
            )}
          </div>
        )
      },
    }
    return [...columnDefs, actionsCol]
  // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [columnDefs, canEditThis, canDeleteThis, canPrintThis, onEdit, onDelete, onPrint, handleDeleteRow])

  return (
    <div style={{ display: 'flex', flexDirection: 'column', height: '100%', gap: 12 }}>
      {/* 标题栏 + 工具栏 */}
      <Flex
        justify="space-between"
        align="center"
        style={{
          padding: '10px 12px',
          border: '1px solid #e6ebf2',
          borderRadius: 10,
          background: '#f8fafd',
        }}
      >
        <Typography.Text style={{ fontSize: 16, fontWeight: 700, color: '#2f3b50' }}>
          {title}
        </Typography.Text>
        <Space wrap split={<div style={{ width: 1, height: 20, background: '#dfe5ef' }} />}>
          <Space wrap>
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
              style={{ width: 240 }}
              onSearch={(v) => {
                searchRef.current = v
                refresh()
              }}
            />
          </Space>

          <Space wrap>
            <Button size="small" icon={<ReloadOutlined />} onClick={refresh}>刷新</Button>

            {canCreate(formName) && onNew && (
              <Button size="small" type="primary" icon={<PlusOutlined />} onClick={onNew}>新建</Button>
            )}

            {canExport(formName) && onExport && (
              <Button size="small" icon={<ExportOutlined />} onClick={onExport}>导出</Button>
            )}

            {extraActions}
          </Space>
        </Space>
      </Flex>

      {/* 数据表格（AG Grid） */}
      <div
        className="ztex-grid-modern"
        style={{
          border: '1px solid #e6ebf2',
          borderRadius: 12,
          background: '#f8fafd',
          padding: 8,
        }}
      >
        <AgGridReact<T>
          theme={ztexTheme}
          columnDefs={allColumnDefs}
          rowModelType="infinite"
          cacheBlockSize={50}
          pagination={true}
          paginationPageSize={50}
          domLayout="autoHeight"
          rowSelection="single"
          onGridReady={onGridReady}
          onFirstDataRendered={(_: FirstDataRenderedEvent) => fitColumns()}
          onGridSizeChanged={(_: GridSizeChangedEvent) => fitColumns()}
          onSortChanged={refresh}
          onRowDoubleClicked={(e) => e.data && onEdit?.(e.data)}
          getRowId={(p) => String(p.data[rowIdField as string])}
          rowHeight={42}
          headerHeight={40}
          suppressCellFocus={true}
          defaultColDef={{
            resizable: true,
            sortable: true,
            minWidth: 80,
            cellStyle: { color: '#374151' },
          }}
          localeText={{
            page: 'Page',
            more: 'More',
            to: 'to',
            of: 'of',
            next: 'Next',
            last: 'Last',
            first: 'First',
            previous: 'Previous',
            loadingOoo: 'Loading...',
            noRowsToShow: 'No data',
          }}
        />
      </div>
    </div>
  )
}

