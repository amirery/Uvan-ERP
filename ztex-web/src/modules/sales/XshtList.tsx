import { useState } from 'react'
import { Select, Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { xshtApi, type XshtListItem } from '@/api/xsht'
import XshtEdit from './XshtEdit'

export default function XshtList() {
  const [filterCompleted, setFilterCompleted] = useState<boolean | undefined>()
  const [refreshVersion, setRefreshVersion] = useState(0)
  const [modalOpen, setModalOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs: ColDef<XshtListItem>[] = [
    { field: '合同号', headerName: '合同号', width: 130, pinned: 'left' },
    {
      field: '日期', headerName: '日期', width: 105,
      valueFormatter: p => p.value ? String(p.value).slice(0, 10) : '',
    },
    { field: '买方简称', headerName: '买方简称', width: 120 },
    { field: '卖方简称', headerName: '卖方简称', width: 120 },
    { field: '合计数量', headerName: '合计数量', width: 90, type: 'numericColumn' },
    {
      field: '合计金额', headerName: '合计金额', width: 105, type: 'numericColumn',
      valueFormatter: p => p.value != null ? Number(p.value).toFixed(2) : '',
    },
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
      <BillListPage<XshtListItem>
        title="销售合同"
        formName="销售合同"
        showDateFilter={false}
        fetchData={params => xshtApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
          completed: filterCompleted,
        })}
        columnDefs={colDefs}
        rowIdField="合同号"
        extraFilters={statusFilter}
        filterKey={`${String(filterCompleted)}-${refreshVersion}`}
        layoutKey={modalOpen}
        onNew={() => { setEditNo(null); setModalOpen(true) }}
        onEdit={row => { setEditNo(row.合同号); setModalOpen(true) }}
        onDelete={row => xshtApi.delete(row.合同号)}
      />
      <XshtEdit
        open={modalOpen}
        contractNo={editNo}
        onClose={() => setModalOpen(false)}
        onSaved={() => {
          setModalOpen(false)
          setRefreshVersion(v => v + 1)
        }}
      />
    </>
  )
}
