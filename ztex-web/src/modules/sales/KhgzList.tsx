import { useState } from 'react'
import { Select, Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { khgzApi, type KhgzListItem } from '@/api/khgz'
import KhgzEdit from './KhgzEdit'

export default function KhgzList() {
  const [filterCompleted, setFilterCompleted] = useState<boolean | undefined>()
  const [refreshVersion, setRefreshVersion] = useState(0)
  const [modalOpen, setModalOpen] = useState(false)
  const [editUuid, setEditUuid] = useState<string | null>(null)

  const colDefs: ColDef<KhgzListItem>[] = [
    {
      field: '日期', headerName: '日期', width: 105,
      valueFormatter: p => p.value ? String(p.value).slice(0, 10) : '',
    },
    {
      field: '客户简称', headerName: '客户简称', width: 120,
      cellStyle: { fontWeight: 500 } as any,
    },
    { field: '联系人', headerName: '联系人', width: 90 },
    { field: '市场', headerName: '市场', width: 90 },
    { field: '采购产品', headerName: '采购产品', width: 130 },
    {
      field: '成交状态', headerName: '成交状态', width: 100,
      cellRenderer: (p: any) => p.value ? <Tag color="blue">{p.value}</Tag> : null,
    },
    { field: '开发人', headerName: '开发人', width: 85 },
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
      <BillListPage<KhgzListItem>
        title="客户跟踪表"
        formName="客户跟踪表"
        showDateFilter={false}
        fetchData={params => khgzApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
          completed: filterCompleted,
        })}
        columnDefs={colDefs}
        rowIdField="Uuid"
        extraFilters={statusFilter}
        filterKey={`${String(filterCompleted)}-${refreshVersion}`}
        layoutKey={modalOpen}
        onNew={() => { setEditUuid(null); setModalOpen(true) }}
        onEdit={row => { setEditUuid(row.Uuid); setModalOpen(true) }}
        onDelete={row => khgzApi.delete(row.Uuid)}
      />
      <KhgzEdit
        open={modalOpen}
        uuid={editUuid}
        onClose={() => setModalOpen(false)}
        onSaved={() => {
          setModalOpen(false)
          setRefreshVersion(v => v + 1)
        }}
      />
    </>
  )
}
