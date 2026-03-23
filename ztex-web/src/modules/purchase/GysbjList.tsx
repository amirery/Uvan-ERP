import { useState } from 'react'
import { Select, Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { gysbjApi, type GysbjListItem } from '@/api/gysbj'
import GysbjEdit from './GysbjEdit'

export default function GysbjList() {
  const [filterCompleted, setFilterCompleted] = useState<boolean | undefined>()
  const [refreshVersion, setRefreshVersion] = useState(0)
  const [modalOpen, setModalOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs: ColDef<GysbjListItem>[] = [
    { field: '报价表号', headerName: '报价表号', width: 130, pinned: 'left' },
    {
      field: '日期', headerName: '日期', width: 105,
      valueFormatter: p => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '品名简述', headerName: '品名简述', width: 200 },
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
      <BillListPage<GysbjListItem>
        title="供应商报价"
        formName="供应商报价"
        showDateFilter={false}
        fetchData={params => gysbjApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
          completed: filterCompleted,
        })}
        columnDefs={colDefs}
        rowIdField="报价表号"
        extraFilters={statusFilter}
        filterKey={`${String(filterCompleted)}-${refreshVersion}`}
        layoutKey={modalOpen}
        onNew={() => { setEditNo(null); setModalOpen(true) }}
        onEdit={row => { setEditNo(row.报价表号 as string); setModalOpen(true) }}
        onDelete={row => gysbjApi.delete(row.报价表号 as string)}
      />
      <GysbjEdit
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
