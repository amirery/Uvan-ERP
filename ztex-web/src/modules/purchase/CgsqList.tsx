import { useState } from 'react'
import { Select, Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { cgsqApi, type CgsqListItem } from '@/api/cgsq'
import CgsqEdit from './CgsqEdit'

export default function CgsqList() {
  const [filterCompleted, setFilterCompleted] = useState<boolean | undefined>()
  const [refreshVersion, setRefreshVersion] = useState(0)
  const [modalOpen, setModalOpen] = useState(false)
  const [editId, setEditId] = useState<string | null>(null)

  const colDefs: ColDef<CgsqListItem>[] = [
    {
      field: '申请日期', headerName: '申请日期', width: 105,
      valueFormatter: p => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '申请部门', headerName: '申请部门', width: 100 },
    { field: '申请人', headerName: '申请人', width: 80 },
    { field: '订单号', headerName: '订单号', width: 120 },
    { field: '客户简称', headerName: '客户简称', width: 120 },
    { field: '业务员名称', headerName: '业务员', width: 80 },
    {
      field: '签审状态', headerName: '签审', width: 80,
      cellRenderer: (p: any) => p.value ? <Tag color="processing">{p.value}</Tag> : null,
    },
    {
      field: '完成', headerName: '完成', width: 65,
      cellRenderer: (p: any) => (
        <Tag color={p.value ? 'success' : 'default'}>{p.value ? '完成' : '-'}</Tag>
      ),
    },
    {
      field: '提交', headerName: '提交', width: 65,
      cellRenderer: (p: any) => (
        <Tag color={p.value ? 'blue' : 'default'}>{p.value ? '已提交' : '-'}</Tag>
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
      <BillListPage<CgsqListItem>
        title="采购申请"
        formName="采购申请"
        showDateFilter={false}
        fetchData={params => cgsqApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
          completed: filterCompleted,
        })}
        columnDefs={colDefs}
        rowIdField="uuid"
        extraFilters={statusFilter}
        filterKey={`${String(filterCompleted)}-${refreshVersion}`}
        layoutKey={modalOpen}
        onNew={() => { setEditId(null); setModalOpen(true) }}
        onEdit={row => { setEditId(row.uuid as string); setModalOpen(true) }}
        onDelete={row => cgsqApi.delete(row.uuid as string)}
      />
      <CgsqEdit
        open={modalOpen}
        uuid={editId}
        onClose={() => setModalOpen(false)}
        onSaved={() => {
          setModalOpen(false)
          setRefreshVersion(v => v + 1)
        }}
      />
    </>
  )
}
