import { useState } from 'react'
import { Select, Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { cgjghtApi, type CgjghtListItem } from '@/api/cgjght'
import CgjghtEdit from './CgjghtEdit'

export default function CgjghtList() {
  const [filterApproved, setFilterApproved] = useState<boolean | undefined>()
  const [refreshVersion, setRefreshVersion] = useState(0)
  const [modalOpen, setModalOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs: ColDef<CgjghtListItem>[] = [
    { field: '合同编号', headerName: '合同编号', width: 130, pinned: 'left' },
    {
      field: '签订时间', headerName: '签订时间', width: 105,
      valueFormatter: p => p.value ? String(p.value).slice(0, 10) : '',
    },
    { field: '客户简称', headerName: '客户简称', width: 120 },
    { field: '外销合同号', headerName: '外销合同号', width: 130 },
    { field: '币别', headerName: '币别', width: 65 },
    { field: '合计数量', headerName: '合计数量', width: 90, type: 'numericColumn' },
    {
      field: '合计金额', headerName: '合计金额', width: 105, type: 'numericColumn',
      valueFormatter: p => p.value != null ? Number(p.value).toFixed(2) : '',
    },
    { field: '业务员名称', headerName: '业务员', width: 80 },
    {
      field: '审批ok', headerName: '审批', width: 70,
      cellRenderer: (p: any) => (
        <Tag color={p.value ? 'success' : 'default'}>{p.value ? '通过' : '-'}</Tag>
      ),
    },
  ]

  const approvedFilter = (
    <Select
      placeholder="审批状态"
      allowClear
      size="small"
      style={{ width: 110 }}
      onChange={v => setFilterApproved(v)}
    >
      <Select.Option value={false}>未审批</Select.Option>
      <Select.Option value={true}>已审批</Select.Option>
    </Select>
  )

  return (
    <>
      <BillListPage<CgjghtListItem>
        title="购销合同"
        formName="购销合同"
        showDateFilter={false}
        fetchData={params => cgjghtApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
          approved: filterApproved,
        })}
        columnDefs={colDefs}
        rowIdField="合同编号"
        extraFilters={approvedFilter}
        filterKey={`${String(filterApproved)}-${refreshVersion}`}
        layoutKey={modalOpen}
        onNew={() => { setEditNo(null); setModalOpen(true) }}
        onEdit={row => { setEditNo(row.合同编号); setModalOpen(true) }}
        onDelete={row => cgjghtApi.delete(row.合同编号)}
      />
      <CgjghtEdit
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
