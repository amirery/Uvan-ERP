import { useState } from 'react'
import { Select, Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { xjdApi, type XjdListItem } from '@/api/xjd'
import XjdEdit from './XjdEdit'

export default function XjdList() {
  const [filterCompleted, setFilterCompleted] = useState<boolean | undefined>()
  const [refreshVersion, setRefreshVersion] = useState(0)
  const [modalOpen, setModalOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs: ColDef<XjdListItem>[] = [
    { field: '询价单号', headerName: '询价单号', width: 130, pinned: 'left' },
    {
      field: '询价日期', headerName: '询价日期', width: 105,
      valueFormatter: p => p.value ? String(p.value).slice(0, 10) : '',
    },
    { field: '客户简称', headerName: '客户简称', width: 120 },
    { field: '币别', headerName: '币别', width: 65 },
    { field: '合计数量', headerName: '合计数量', width: 90, type: 'numericColumn' },
    {
      field: '合计金额', headerName: '合计金额', width: 105, type: 'numericColumn',
      valueFormatter: p => p.value != null ? Number(p.value).toFixed(2) : '',
    },
    { field: '业务员名称', headerName: '业务员', width: 80 },
    {
      field: '是否完成', headerName: '完成', width: 65,
      cellRenderer: (p: any) => (
        <Tag color={p.value ? 'success' : 'default'}>{p.value ? '完成' : '-'}</Tag>
      ),
    },
    {
      field: '作废', headerName: '作废', width: 60,
      cellRenderer: (p: any) => p.value ? <Tag color="error">作废</Tag> : null,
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
      <BillListPage<XjdListItem>
        title="客户询价单"
        formName="客户询价单"
        showDateFilter={false}
        fetchData={params => xjdApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
          completed: filterCompleted,
        })}
        columnDefs={colDefs}
        rowIdField="询价单号"
        extraFilters={statusFilter}
        filterKey={`${String(filterCompleted)}-${refreshVersion}`}
        layoutKey={modalOpen}
        onNew={() => { setEditNo(null); setModalOpen(true) }}
        onEdit={row => { setEditNo(row.询价单号); setModalOpen(true) }}
        onDelete={row => xjdApi.delete(row.询价单号)}
      />
      <XjdEdit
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
