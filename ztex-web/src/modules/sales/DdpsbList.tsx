import { useState } from 'react'
import { Select, Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { ddpsbApi, type DdpsbListItem } from '@/api/ddpsb'
import DdpsbEdit from './DdpsbEdit'

export default function DdpsbList() {
  const [filterCompleted, setFilterCompleted] = useState<boolean | undefined>()
  const [refreshVersion, setRefreshVersion] = useState(0)
  const [modalOpen, setModalOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs: ColDef<DdpsbListItem>[] = [
    {
      field: '评审号', headerName: '评审号', width: 130, pinned: 'left',
      cellStyle: { color: '#1677ff' } as any,
    },
    {
      field: '日期', headerName: '日期', width: 105,
      valueFormatter: p => p.value ? String(p.value).slice(0, 10) : '',
    },
    { field: '客户简称', headerName: '客户简称', width: 120 },
    { field: '客户订单号', headerName: '客户订单号', width: 130 },
    { field: '产品名称', headerName: '产品名称', flex: 1, minWidth: 150 },
    { field: '订单数量', headerName: '订单数量', width: 90 },
    {
      field: '客户要货日期', headerName: '客户要货日期', width: 120,
      valueFormatter: p => p.value ? String(p.value).slice(0, 10) : '',
    },
    {
      field: 'Pmc评审交期', headerName: 'PMC评审交期', width: 120,
      valueFormatter: p => p.value ? String(p.value).slice(0, 10) : '',
    },
    { field: '业务员名称', headerName: '业务员', width: 80 },
    {
      field: '签审状态', headerName: '签审状态', width: 90,
      cellRenderer: (p: any) => p.value ? <Tag color="processing">{p.value}</Tag> : null,
    },
    {
      field: '完成', headerName: '完成', width: 70,
      cellRenderer: (p: any) => (
        <Tag color={p.value ? 'success' : 'default'}>{p.value ? '完成' : '-'}</Tag>
      ),
    },
  ]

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
      <BillListPage<DdpsbListItem>
        title="订单评审表"
        formName="订单评审表"
        showDateFilter={false}
        fetchData={params => ddpsbApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
          completed: filterCompleted,
        })}
        columnDefs={colDefs}
        rowIdField="评审号"
        extraFilters={statusFilter}
        filterKey={`${String(filterCompleted)}-${refreshVersion}`}
        layoutKey={modalOpen}
        onNew={() => { setEditNo(null); setModalOpen(true) }}
        onEdit={row => { setEditNo(row.评审号); setModalOpen(true) }}
        onDelete={row => ddpsbApi.delete(row.评审号)}
      />
      <DdpsbEdit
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
