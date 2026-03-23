import { useMemo, useState } from 'react'
import { Select, Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { fhsqdApi } from '@/api/fhsqd'
import FhsqdEdit from './FhsqdEdit'

type GridRow = Record<string, unknown>

function pickString(row: GridRow, keys: string[]): string {
  for (const key of keys) {
    const value = row[key]
    if (value != null && value !== '') return String(value)
  }
  return ''
}

function pickNumber(row: GridRow, keys: string[]): number | undefined {
  for (const key of keys) {
    const value = row[key]
    if (value == null || value === '') continue
    const n = Number(value)
    if (!Number.isNaN(n)) return n
  }
  return undefined
}

function pickBoolean(row: GridRow, keys: string[]): boolean {
  for (const key of keys) {
    const value = row[key]
    if (value == null || value === '') continue
    return Boolean(value)
  }
  return false
}

function compareText(a: string, b: string, order: 'asc' | 'desc'): number {
  const dir = order === 'asc' ? 1 : -1
  return a.localeCompare(b, 'zh-CN', { numeric: true, sensitivity: 'base' }) * dir
}

export default function FhsqdList() {
  const [filterCompleted, setFilterCompleted] = useState<boolean | undefined>()
  const [refreshVersion, setRefreshVersion] = useState(0)
  const [modalOpen, setModalOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs = useMemo<ColDef<GridRow>[]>(() => [
    {
      colId: 'applyNo',
      headerName: '申请单号',
      width: 150,
      pinned: 'left',
      valueGetter: p => pickString(p.data ?? {}, ['申请单号']),
      cellStyle: { fontFamily: 'monospace', color: '#4f46e5', fontWeight: 500, fontSize: '12px' } as any,
    },
    {
      colId: 'date',
      headerName: '日期',
      width: 105,
      valueGetter: p => pickString(p.data ?? {}, ['日期']).slice(0, 10),
    },
    {
      colId: 'buyerShort',
      headerName: '买方简称',
      width: 120,
      valueGetter: p => pickString(p.data ?? {}, ['买方简称']),
    },
    {
      colId: 'goodsDesc',
      headerName: '商品描述',
      width: 160,
      valueGetter: p => pickString(p.data ?? {}, ['商品描述']),
    },
    {
      colId: 'totalQty',
      headerName: '合计数量',
      width: 95,
      valueGetter: p => pickNumber(p.data ?? {}, ['合计数量']),
      cellStyle: { textAlign: 'right' } as any,
      valueFormatter: p => (p.value != null ? Number(p.value).toLocaleString('en-US') : ''),
    },
    {
      colId: 'totalAmt',
      headerName: '合计金额',
      width: 110,
      valueGetter: p => pickNumber(p.data ?? {}, ['合计金额']),
      cellStyle: { fontWeight: 500, textAlign: 'right' } as any,
      valueFormatter: p => (
        p.value != null
          ? Number(p.value).toLocaleString('en-US', { minimumFractionDigits: 2, maximumFractionDigits: 2 })
          : ''
      ),
    },
    {
      colId: 'applicant',
      headerName: '申请人',
      width: 90,
      valueGetter: p => pickString(p.data ?? {}, ['申请人']),
    },
    {
      colId: 'salesName',
      headerName: '业务员名称',
      width: 100,
      valueGetter: p => pickString(p.data ?? {}, ['业务员名称']),
    },
    {
      colId: 'signStatus',
      headerName: '签审状态',
      width: 90,
      valueGetter: p => pickString(p.data ?? {}, ['签审状态']),
      cellRenderer: (p: any) => (p.value ? <Tag color="processing">{p.value}</Tag> : null),
    },
    {
      colId: 'completed',
      headerName: '完成',
      width: 70,
      valueGetter: p => pickBoolean(p.data ?? {}, ['完成']),
      cellRenderer: (p: any) => (p.value ? <Tag className="status-done">完成</Tag> : null),
    },
  ], [])

  const statusFilter = (
    <Select
      placeholder="完成状态"
      allowClear
      size="small"
      style={{ width: 110 }}
      onChange={v => setFilterCompleted(v)}
    >
      <Select.Option value={false}>未完成</Select.Option>
      <Select.Option value={true}>已完成</Select.Option>
    </Select>
  )

  return (
    <>
      <BillListPage<GridRow>
        title="发货申请单"
        formName="发货申请单"
        showDateFilter={false}
        fetchData={async params => {
          const result = await fhsqdApi.list({
            page: params.page,
            pageSize: params.pageSize,
            search: params.search as string,
            completed: filterCompleted,
          })
          const items = [...(result.items as unknown as GridRow[])]
          const order = params.sortOrder
          const field = params.sortField

          if (order && field) {
            items.sort((a, b) => {
              switch (field) {
                case 'applyNo':
                  return compareText(pickString(a, ['申请单号']), pickString(b, ['申请单号']), order)
                case 'date':
                  return compareText(pickString(a, ['日期']), pickString(b, ['日期']), order)
                case 'buyerShort':
                  return compareText(pickString(a, ['买方简称']), pickString(b, ['买方简称']), order)
                case 'goodsDesc':
                  return compareText(pickString(a, ['商品描述']), pickString(b, ['商品描述']), order)
                case 'totalQty': {
                  const av = pickNumber(a, ['合计数量']) ?? 0
                  const bv = pickNumber(b, ['合计数量']) ?? 0
                  return (av - bv) * (order === 'asc' ? 1 : -1)
                }
                case 'totalAmt': {
                  const av = pickNumber(a, ['合计金额']) ?? 0
                  const bv = pickNumber(b, ['合计金额']) ?? 0
                  return (av - bv) * (order === 'asc' ? 1 : -1)
                }
                case 'applicant':
                  return compareText(pickString(a, ['申请人']), pickString(b, ['申请人']), order)
                case 'salesName':
                  return compareText(pickString(a, ['业务员名称']), pickString(b, ['业务员名称']), order)
                case 'signStatus':
                  return compareText(pickString(a, ['签审状态']), pickString(b, ['签审状态']), order)
                case 'completed': {
                  const av = pickBoolean(a, ['完成']) ? 1 : 0
                  const bv = pickBoolean(b, ['完成']) ? 1 : 0
                  return (av - bv) * (order === 'asc' ? 1 : -1)
                }
                default:
                  return 0
              }
            })
          }

          return { items, total: result.total }
        }}
        columnDefs={colDefs}
        rowIdField="申请单号"
        extraFilters={statusFilter}
        filterKey={`${String(filterCompleted)}-${refreshVersion}`}
        layoutKey={modalOpen}
        onNew={() => { setEditNo(null); setModalOpen(true) }}
        onEdit={row => {
          const no = pickString(row, ['申请单号'])
          if (!no) return
          setEditNo(no)
          setModalOpen(true)
        }}
        onDelete={async row => {
          const no = pickString(row, ['申请单号'])
          if (!no) return
          await fhsqdApi.delete(no)
        }}
      />
      <FhsqdEdit
        open={modalOpen}
        no={editNo}
        onClose={() => setModalOpen(false)}
        onSaved={() => {
          setModalOpen(false)
          setRefreshVersion(v => v + 1)
        }}
      />
    </>
  )
}
