import { useRef, useState, useCallback } from 'react'
import { Button, Space, Popconfirm, message, Input, DatePicker, Typography, Flex } from 'antd'
import { PlusOutlined, ReloadOutlined, ExportOutlined, DeleteOutlined, SearchOutlined } from '@ant-design/icons'
import { AgGridReact } from 'ag-grid-react'
import type { ColDef, GridReadyEvent, IGetRowsParams, GridApi } from 'ag-grid-community'
import { AllCommunityModule, ModuleRegistry } from 'ag-grid-community'
import 'ag-grid-community/styles/ag-grid.css'
import 'ag-grid-community/styles/ag-theme-quartz.css'
import { usePermission } from '@/hooks/usePermission'

ModuleRegistry.registerModules([AllCommunityModule])

const { RangePicker } = DatePicker

export interface BillListPageProps<T> {
  title: string
  formName: string          // 对应 Delphi 中的窗体名，用于权限判断

  // 数据获取：服务端分页，返回 { items, total }
  fetchData: (params: {
    page: number
    pageSize: number
    search?: string
    dateFrom?: string
    dateTo?: string
    [key: string]: unknown
  }) => Promise<{ items: T[]; total: number }>

  columnDefs: ColDef<T>[]

  // 操作回调
  onNew?: () => void
  onEdit?: (row: T) => void
  onDelete?: (row: T) => Promise<void>
  onPrint?: (row: T) => void
  onExport?: () => void

  // 是否显示日期范围搜索
  showDateFilter?: boolean
  rowIdField?: keyof T      // 行唯一标识字段名，默认 'id'

  // 额外工具栏按钮
  extraActions?: React.ReactNode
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
}: BillListPageProps<T>) {
  const { canCreate, canEdit, canDelete, canPrint, canExport } = usePermission()
  const gridApiRef = useRef<GridApi | null>(null)
  const [selectedRow, setSelectedRow] = useState<T | null>(null)
  const [searchText, setSearchText] = useState('')
  const [dateRange, setDateRange] = useState<[string, string] | null>(null)

  const onGridReady = useCallback((e: GridReadyEvent) => {
    gridApiRef.current = e.api

    // 服务端数据源（对应 Delphi TDataSource / TADOQuery 分页）
    e.api.setGridOption('datasource', {
      getRows: async (params: IGetRowsParams) => {
        const page = Math.floor(params.startRow / 50) + 1
        try {
          const result = await fetchData({
            page,
            pageSize: 50,
            search: searchText || undefined,
            dateFrom: dateRange?.[0],
            dateTo: dateRange?.[1],
          })
          params.successCallback(result.items as Record<string, unknown>[], result.total)
        } catch {
          params.failCallback()
        }
      },
    })
  }, [fetchData, searchText, dateRange])

  const refresh = useCallback(() => {
    gridApiRef.current?.refreshInfiniteCache()
  }, [])

  const handleDelete = async () => {
    if (!selectedRow || !onDelete) return
    try {
      await onDelete(selectedRow)
      message.success('删除成功')
      refresh()
      setSelectedRow(null)
    } catch {
      message.error('删除失败')
    }
  }

  return (
    <div style={{ display: 'flex', flexDirection: 'column', height: '100%', gap: 12 }}>
      {/* 标题栏 */}
      <Flex justify="space-between" align="center">
        <Typography.Title level={4} style={{ margin: 0 }}>{title}</Typography.Title>

        {/* 工具栏 */}
        <Space wrap>
          {showDateFilter && (
            <RangePicker
              size="small"
              onChange={(_, strs) => setDateRange(strs[0] && strs[1] ? [strs[0], strs[1]] : null)}
            />
          )}
          <Input.Search
            size="small"
            placeholder="搜索..."
            allowClear
            style={{ width: 200 }}
            onSearch={(v) => { setSearchText(v); refresh() }}
          />
          <Button size="small" icon={<ReloadOutlined />} onClick={refresh}>刷新</Button>

          {canCreate(formName) && onNew && (
            <Button size="small" type="primary" icon={<PlusOutlined />} onClick={onNew}>新建</Button>
          )}

          {canEdit(formName) && onEdit && selectedRow && (
            <Button size="small" onClick={() => onEdit(selectedRow)} icon={<SearchOutlined />}>编辑</Button>
          )}

          {canDelete(formName) && onDelete && selectedRow && (
            <Popconfirm title="确认删除？" onConfirm={handleDelete}>
              <Button size="small" danger icon={<DeleteOutlined />}>删除</Button>
            </Popconfirm>
          )}

          {canPrint(formName) && onPrint && selectedRow && (
            <Button size="small" onClick={() => onPrint(selectedRow)}>打印</Button>
          )}

          {canExport(formName) && onExport && (
            <Button size="small" icon={<ExportOutlined />} onClick={onExport}>导出</Button>
          )}

          {extraActions}
        </Space>
      </Flex>

      {/* 数据表格（AG Grid） */}
      <div className="ag-theme-quartz" style={{ flex: 1, minHeight: 400 }}>
        <AgGridReact<T>
          columnDefs={columnDefs}
          rowModelType="infinite"
          cacheBlockSize={50}
          pagination={true}
          paginationPageSize={50}
          rowSelection="single"
          onGridReady={onGridReady}
          onRowClicked={(e) => setSelectedRow(e.data ?? null)}
          onRowDoubleClicked={(e) => e.data && onEdit?.(e.data)}
          getRowId={(p) => String(p.data[rowIdField as string])}
          suppressCellFocus={false}
          defaultColDef={{
            resizable: true,
            sortable: true,
            minWidth: 80,
          }}
          localeText={{
            // 中文化部分常用文本
            page: '页',
            more: '更多',
            to: '至',
            of: '共',
            next: '下一页',
            last: '末页',
            first: '首页',
            previous: '上一页',
            loadingOoo: '加载中...',
            noRowsToShow: '暂无数据',
          }}
        />
      </div>
    </div>
  )
}
