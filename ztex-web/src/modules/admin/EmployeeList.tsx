import { useState } from 'react'
import { Tag } from 'antd'
import type { ColDef } from 'ag-grid-community'
import BillListPage from '@/components/base/BillListPage'
import { employeeApi, type EmployeeListItem } from '@/api/employee'
import EmployeeEdit from './EmployeeEdit'

export default function EmployeeList() {
  const [refreshVersion, setRefreshVersion] = useState(0)
  const [modalOpen, setModalOpen] = useState(false)
  const [editSysId, setEditSysId] = useState<string | null>(null)

  const colDefs: ColDef<EmployeeListItem>[] = [
    { field: '编号', headerName: '编号', width: 100 },
    {
      field: '姓名', headerName: '姓名', width: 100,
      cellStyle: { fontWeight: 500 } as any,
    },
    { field: '所属公司', headerName: '所属公司', width: 150 },
    { field: '所属部门', headerName: '所属部门', width: 120 },
    { field: '性别', headerName: '性别', width: 65 },
    {
      field: '入职日期', headerName: '入职日期', width: 105,
      valueFormatter: p => p.value ? String(p.value).slice(0, 10) : '',
    },
    { field: '岗位级别', headerName: '岗位级别', width: 100 },
    {
      field: '启用', headerName: '启用', width: 75,
      cellRenderer: (p: any) => (
        <Tag color={p.value ? 'green' : 'red'}>{p.value ? '启用' : '停用'}</Tag>
      ),
    },
  ]

  return (
    <>
      <BillListPage<EmployeeListItem>
        title="员工管理"
        formName="员工管理"
        showDateFilter={false}
        fetchData={params => employeeApi.list({
          page: params.page,
          pageSize: params.pageSize,
          search: params.search as string,
        })}
        columnDefs={colDefs}
        rowIdField="SysId"
        filterKey={String(refreshVersion)}
        layoutKey={modalOpen}
        onNew={() => { setEditSysId(null); setModalOpen(true) }}
        onEdit={row => { setEditSysId(row.SysId); setModalOpen(true) }}
        onDelete={row => employeeApi.delete(row.SysId)}
      />
      <EmployeeEdit
        open={modalOpen}
        sysId={editSysId}
        onClose={() => setModalOpen(false)}
        onSaved={() => {
          setModalOpen(false)
          setRefreshVersion(v => v + 1)
        }}
      />
    </>
  )
}
