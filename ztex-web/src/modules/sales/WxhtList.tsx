import { useMemo, useState } from 'react'
import { Select, Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { wxhtApi } from '@/api/salesContracts'
import WxhtEdit from './WxhtEdit'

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

export default function WxhtList() {
  const [filterCompleted, setFilterCompleted] = useState<boolean | undefined>()
  const [refreshVersion, setRefreshVersion] = useState(0)
  const [drawerOpen, setDrawerOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs = useMemo<ColDef<GridRow>[]>(() => [
    {
      colId: 'contractNo',
      headerName: '合同号',
      width: 150,
      pinned: 'left',
      valueGetter: p => pickString(p.data ?? {}, ['合同号', '鍚堝悓鍙?']),
      cellStyle: { fontFamily: 'monospace', color: '#4f46e5', fontWeight: 500, fontSize: '12px' } as any,
    },
    {
      colId: 'date',
      headerName: '日期',
      width: 105,
      valueGetter: p => pickString(p.data ?? {}, ['日期', '鏃ユ湡']).slice(0, 10),
    },
    {
      colId: 'customerShort',
      headerName: '客户简称',
      width: 120,
      valueGetter: p => pickString(p.data ?? {}, ['客户简称', '瀹㈡埛绠€绉?']),
      cellStyle: { fontWeight: 500, color: '#111827' } as any,
    },
    {
      colId: 'customerOrderNo',
      headerName: '客户订单号',
      width: 130,
      valueGetter: p => pickString(p.data ?? {}, ['客户订单号', '瀹㈡埛璁㈠崟鍙?']),
    },
    {
      colId: 'currency',
      headerName: '币别',
      width: 65,
      valueGetter: p => pickString(p.data ?? {}, ['外币币别', '澶栧竵甯佸埆']),
    },
    {
      colId: 'totalQty',
      headerName: '合计数量',
      width: 90,
      valueGetter: p => pickNumber(p.data ?? {}, ['合计数量', '鍚堣鏁伴噺']),
      cellStyle: { textAlign: 'right' } as any,
      valueFormatter: p => (p.value != null ? Number(p.value).toLocaleString('en-US') : ''),
    },
    {
      colId: 'totalAmt',
      headerName: '合计金额',
      width: 105,
      valueGetter: p => pickNumber(p.data ?? {}, ['合计金额', '鍚堣閲戦']),
      cellStyle: { fontWeight: 500, textAlign: 'right' } as any,
      valueFormatter: p => (
        p.value != null
          ? Number(p.value).toLocaleString('en-US', { minimumFractionDigits: 2, maximumFractionDigits: 2 })
          : ''
      ),
    },
    {
      colId: 'salesName',
      headerName: '业务员',
      width: 80,
      valueGetter: p => pickString(p.data ?? {}, ['业务员名称', '涓氬姟鍛樺悕绉?']),
    },
    {
      colId: 'signStatus',
      headerName: '签审',
      width: 80,
      valueGetter: p => pickString(p.data ?? {}, ['签审状态', '绛惧鐘舵€?']),
      cellRenderer: (p: any) => (p.value ? <Tag color="processing">{p.value}</Tag> : null),
    },
    {
      colId: 'approved',
      headerName: '审批',
      width: 65,
      valueGetter: p => pickBoolean(p.data ?? {}, ['审批ok', '瀹℃壒ok']),
      cellRenderer: (p: any) => (p.value ? <Tag className="status-pass">通过</Tag> : null),
    },
    {
      colId: 'completed',
      headerName: '完成',
      width: 65,
      valueGetter: p => pickBoolean(p.data ?? {}, ['完成', '瀹屾垚']),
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
        title="外销合同"
        formName="外销合同"
        showDateFilter={false}
        fetchData={async params => {
          const result = await wxhtApi.list({
            page: params.page,
            pageSize: params.pageSize,
            search: params.search as string,
            completed: filterCompleted,
            // Local sort: backend field names are not aligned with grid colIds.
            sortField: undefined,
            sortOrder: undefined,
          })
          const items = [...(result.items as unknown as GridRow[])]
          const order = params.sortOrder
          const field = params.sortField

          if (order && field) {
            items.sort((a, b) => {
              switch (field) {
                case 'contractNo':
                  return compareText(
                    pickString(a, ['合同号', '鍚堝悓鍙?']),
                    pickString(b, ['合同号', '鍚堝悓鍙?']),
                    order,
                  )
                case 'date':
                  return compareText(
                    pickString(a, ['日期', '鏃ユ湡']),
                    pickString(b, ['日期', '鏃ユ湡']),
                    order,
                  )
                case 'customerShort':
                  return compareText(
                    pickString(a, ['客户简称', '瀹㈡埛绠€绉?']),
                    pickString(b, ['客户简称', '瀹㈡埛绠€绉?']),
                    order,
                  )
                case 'customerOrderNo':
                  return compareText(
                    pickString(a, ['客户订单号', '瀹㈡埛璁㈠崟鍙?']),
                    pickString(b, ['客户订单号', '瀹㈡埛璁㈠崟鍙?']),
                    order,
                  )
                case 'currency':
                  return compareText(
                    pickString(a, ['外币币别', '澶栧竵甯佸埆']),
                    pickString(b, ['外币币别', '澶栧竵甯佸埆']),
                    order,
                  )
                case 'totalQty': {
                  const av = pickNumber(a, ['合计数量', '鍚堣鏁伴噺']) ?? 0
                  const bv = pickNumber(b, ['合计数量', '鍚堣鏁伴噺']) ?? 0
                  return (av - bv) * (order === 'asc' ? 1 : -1)
                }
                case 'totalAmt': {
                  const av = pickNumber(a, ['合计金额', '鍚堣閲戦']) ?? 0
                  const bv = pickNumber(b, ['合计金额', '鍚堣閲戦']) ?? 0
                  return (av - bv) * (order === 'asc' ? 1 : -1)
                }
                case 'salesName':
                  return compareText(
                    pickString(a, ['业务员名称', '涓氬姟鍛樺悕绉?']),
                    pickString(b, ['业务员名称', '涓氬姟鍛樺悕绉?']),
                    order,
                  )
                case 'signStatus':
                  return compareText(
                    pickString(a, ['签审状态', '绛惧鐘舵€?']),
                    pickString(b, ['签审状态', '绛惧鐘舵€?']),
                    order,
                  )
                case 'approved': {
                  const av = pickBoolean(a, ['审批ok', '瀹℃壒ok']) ? 1 : 0
                  const bv = pickBoolean(b, ['审批ok', '瀹℃壒ok']) ? 1 : 0
                  return (av - bv) * (order === 'asc' ? 1 : -1)
                }
                case 'completed': {
                  const av = pickBoolean(a, ['完成', '瀹屾垚']) ? 1 : 0
                  const bv = pickBoolean(b, ['完成', '瀹屾垚']) ? 1 : 0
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
        rowIdField="合同号"
        extraFilters={statusFilter}
        filterKey={`${String(filterCompleted)}-${refreshVersion}`}
        layoutKey={drawerOpen}
        onNew={() => { setEditNo(null); setDrawerOpen(true) }}
        onEdit={row => {
          const no = pickString(row, ['合同号', '鍚堝悓鍙?'])
          if (!no) return
          setEditNo(no)
          setDrawerOpen(true)
        }}
        onDelete={async row => {
          const no = pickString(row, ['合同号', '鍚堝悓鍙?'])
          if (!no) return
          await wxhtApi.delete(no)
        }}
      />
      <WxhtEdit
        open={drawerOpen}
        contractNo={editNo}
        onClose={() => setDrawerOpen(false)}
        onSaved={() => {
          setDrawerOpen(false)
          setRefreshVersion(v => v + 1)
        }}
      />
    </>
  )
}
