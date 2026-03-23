import { useState } from 'react'
import { Select, Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { payreqApi, type PayreqListItem } from '@/api/payreq'
import PayreqEdit from './PayreqEdit'

export default function PayreqList() {
  const [filterPaid, setFilterPaid] = useState<boolean | undefined>()
  const [refreshVersion, setRefreshVersion] = useState(0)
  const [modalOpen, setModalOpen] = useState(false)
  const [editNo, setEditNo] = useState<string | null>(null)

  const colDefs: ColDef<PayreqListItem>[] = [
    { field: '申请单号', headerName: '申请单号', width: 130, pinned: 'left' },
    {
      field: '日期', headerName: '日期', width: 105,
      valueFormatter: p => p.value ? p.value.slice(0, 10) : '',
    },
    { field: '款项内容', headerName: '款项内容', width: 180 },
    { field: '收款单位', headerName: '收款单位', width: 150 },
    { field: '币别', headerName: '币别', width: 65 },
    {
      field: '金额', headerName: '金额', width: 110, type: 'numericColumn',
      valueFormatter: p => p.value != null ? p.value.toFixed(2) : '',
    },
    { field: '申请人', headerName: '申请人', width: 80 },
    {
      field: '签审状态', headerName: '签审', width: 80,
      cellRenderer: (p: any) => p.value ? <Tag color="processing">{p.value}</Tag> : null,
    },
    {
      field: '是否已付', headerName: '付款', width: 70,
      cellRenderer: (p: any) => (
        <Tag color={p.value ? 'success' : 'default'}>{p.value ? '已付' : '未付'}</Tag>
      ),
    },
  ]

  const paidFilter = (
    <Select
      placeholder="付款状态"
      allowClear
      size="small"
      style={{ width: 110 }}
      onChange={v => setFilterPaid(v)}
    >
      <Select.Option value={false}>未付款</Select.Option>
      <Select.Option value={true}>已付款</Select.Option>
    </Select>
  )

  return (
    <>
      <BillListPage<PayreqListItem>
        title="付款申请"
        formName="付款申请"
        showDateFilter={false}
        fetchData={params => payreqApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
          paid: filterPaid,
        })}
        columnDefs={colDefs}
        rowIdField="申请单号"
        extraFilters={paidFilter}
        filterKey={`${String(filterPaid)}-${refreshVersion}`}
        layoutKey={modalOpen}
        onNew={() => { setEditNo(null); setModalOpen(true) }}
        onEdit={row => { setEditNo(row.申请单号 as string); setModalOpen(true) }}
        onDelete={row => payreqApi.delete(row.申请单号 as string)}
      />
      <PayreqEdit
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
