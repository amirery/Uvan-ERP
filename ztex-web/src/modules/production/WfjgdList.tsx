import { useMemo, useState } from 'react'
import { Select, Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { wfjgdApi } from '@/api/wfjgd'
import WfjgdEdit from './WfjgdEdit'

type GridRow = Record<string, unknown>

export default function WfjgdList() {
  const [filterCompleted, setFilterCompleted] = useState<boolean | undefined>()
  const [refreshVersion, setRefreshVersion] = useState(0)
  const [modalOpen, setModalOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs = useMemo<ColDef<GridRow>[]>(() => [
    {
      field: '加工单号',
      headerName: '加工单号',
      width: 150,
      pinned: 'left',
      cellStyle: { color: '#1677ff', fontWeight: 500 } as any,
    },
    {
      field: '交货日期',
      headerName: '交货日期',
      width: 105,
      valueFormatter: (p: any) => p.value ? String(p.value).slice(0, 10) : '',
    },
    {
      field: '订单号',
      headerName: '订单号',
      width: 140,
    },
    {
      field: '加工单位简称',
      headerName: '加工单位',
      width: 140,
    },
    {
      field: '外发负责人',
      headerName: '外发负责人',
      width: 100,
    },
    {
      field: '业务员名称',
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
        title="外发加工单"
        formName="外发加工单"
        showDateFilter={false}
        fetchData={async params => {
          const result = await wfjgdApi.list({
            page: params.page,
            pageSize: params.pageSize,
            search: params.search as string,
            completed: filterCompleted,
          })
          return { items: result.items as unknown as GridRow[], total: result.total }
        }}
        columnDefs={colDefs}
        rowIdField="加工单号"
        extraFilters={statusFilter}
        filterKey={`${String(filterCompleted)}-${refreshVersion}`}
        layoutKey={modalOpen}
        onNew={() => { setEditNo(null); setModalOpen(true) }}
        onEdit={row => {
          const no = row['加工单号'] as string
          if (!no) return
          setEditNo(no)
          setModalOpen(true)
        }}
        onDelete={async row => {
          const no = row['加工单号'] as string
          if (!no) return
          await wfjgdApi.delete(no)
        }}
      />
      <WfjgdEdit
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
