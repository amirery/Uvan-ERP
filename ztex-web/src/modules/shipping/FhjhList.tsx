import { useMemo, useState } from 'react'
import { Select, Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { fhjhApi } from '@/api/fhjh'
import FhjhEdit from './FhjhEdit'

type GridRow = Record<string, unknown>

export default function FhjhList() {
  const [filterCompleted, setFilterCompleted] = useState<boolean | undefined>()
  const [refreshVersion, setRefreshVersion] = useState(0)
  const [modalOpen, setModalOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs = useMemo<ColDef<GridRow>[]>(() => [
    {
      field: '计划号',
      headerName: '计划号',
      width: 150,
      pinned: 'left',
      cellStyle: { color: '#1677ff', fontWeight: 500 } as any,
    },
    {
      field: '日期',
      headerName: '日期',
      width: 105,
      valueFormatter: (p: any) => p.value ? String(p.value).slice(0, 10) : '',
    },
    {
      field: '买方简称',
      headerName: '买方简称',
      width: 130,
    },
    {
      field: '商品描述',
      headerName: '商品描述',
      width: 160,
    },
    {
      field: '合计数量',
      headerName: '合计数量',
      width: 95,
      cellStyle: { textAlign: 'right' } as any,
      valueFormatter: (p: any) => p.value != null ? Number(p.value).toLocaleString('en-US') : '',
    },
    {
      field: '合计金额',
      headerName: '合计金额',
      width: 110,
      cellStyle: { fontWeight: 500, textAlign: 'right' } as any,
      valueFormatter: (p: any) => p.value != null
        ? Number(p.value).toLocaleString('en-US', { minimumFractionDigits: 2, maximumFractionDigits: 2 })
        : '',
    },
    {
      field: '业务员',
      headerName: '业务员',
      width: 90,
    },
    {
      field: '签审状态',
      headerName: '签审状态',
      width: 95,
      cellRenderer: (p: any) => p.value ? <Tag color="processing">{p.value}</Tag> : null,
    },
    {
      field: '完成',
      headerName: '完成',
      width: 70,
      cellRenderer: (p: any) => p.value ? <Tag color="blue">完成</Tag> : null,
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
        title="发货计划"
        formName="发货计划"
        showDateFilter={false}
        fetchData={async params => {
          const result = await fhjhApi.list({
            page: params.page,
            pageSize: params.pageSize,
            search: params.search as string,
            completed: filterCompleted,
          })
          return { items: result.items as unknown as GridRow[], total: result.total }
        }}
        columnDefs={colDefs}
        rowIdField="计划号"
        extraFilters={statusFilter}
        filterKey={`${String(filterCompleted)}-${refreshVersion}`}
        layoutKey={modalOpen}
        onNew={() => { setEditNo(null); setModalOpen(true) }}
        onEdit={row => {
          const no = row['计划号'] as string
          if (!no) return
          setEditNo(no)
          setModalOpen(true)
        }}
        onDelete={async row => {
          const no = row['计划号'] as string
          if (!no) return
          await fhjhApi.delete(no)
        }}
      />
      <FhjhEdit
        open={modalOpen}
        billNo={editNo}
        onClose={() => setModalOpen(false)}
        onSaved={() => {
          setModalOpen(false)
          setRefreshVersion(v => v + 1)
        }}
      />
    </>
  )
}
