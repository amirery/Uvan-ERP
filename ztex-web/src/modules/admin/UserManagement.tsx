import { useState } from 'react'
import {
  Button,
  Form,
  Input,
  Modal,
  Popconfirm,
  Select,
  Space,
  Tag,
  Tooltip,
  Typography,
  message,
} from 'antd'
import {
  DeleteOutlined,
  EditOutlined,
  KeyOutlined,
} from '@ant-design/icons'
import { useMutation, useQuery } from '@tanstack/react-query'
import type { ColDef } from 'ag-grid-community'
import type { AxiosError } from 'axios'
import BillListPage from '@/components/base/BillListPage'
import { deptApi, userApi, type UserDetail, type UserListItem, type UpdateUserRequest } from '@/api/users'

type UserGridRow = UserListItem

const { Option } = Select

const JOB_OPTIONS = [
  { value: 'A', label: 'A - 系统管理员' },
  { value: 'B', label: 'B - 总经理' },
  { value: 'C', label: 'C - 销售经理' },
  { value: 'D', label: 'D - 业务员' },
  { value: 'E', label: 'E - 审证员' },
  { value: 'F', label: 'F - 跟单员' },
  { value: 'G', label: 'G - 财务员' },
  { value: 'H', label: 'H - 采购员' },
  { value: 'I', label: 'I - 仓库员' },
  { value: 'J', label: 'J - 仓库管理员' },
  { value: 'K', label: 'K - 生产班组' },
]

const STATUS_OPTIONS = [
  { value: '启用', label: '启用' },
  { value: '停用', label: '停用' },
]

type ModalMode = 'create' | 'edit' | 'resetPwd' | null

function getErrorMessage(error: unknown, fallback: string) {
  const axiosError = error as AxiosError<{ message?: string }>
  return axiosError.response?.data?.message ?? fallback
}

function getUserStatusTone(status?: string) {
  if (status === '启用') return 'is-active'
  if (status === '停用') return 'is-inactive'
  return ''
}

export default function UserManagement() {
  const [modalMode, setModalMode] = useState<ModalMode>(null)
  const [currentUser, setCurrentUser] = useState<Partial<UserDetail> | null>(null)
  const [filterStatus, setFilterStatus] = useState<string | undefined>()
  const [refreshVersion, setRefreshVersion] = useState(0)
  const [form] = Form.useForm()
  const [pwdForm] = Form.useForm()

  const { data: depts = [] } = useQuery({
    queryKey: ['depts'],
    queryFn: () => deptApi.list(),
    staleTime: 5 * 60 * 1000,
  })

  const createMut = useMutation({
    mutationFn: userApi.create,
    onSuccess: () => {
      message.success('用户已创建')
      closeModal()
      refresh()
    },
    onError: (error) => message.error(getErrorMessage(error, '创建失败')),
  })

  const updateMut = useMutation({
    mutationFn: ({ id, data }: { id: string; data: UpdateUserRequest }) =>
      userApi.update(id, data),
    onSuccess: () => {
      message.success('保存成功')
      closeModal()
      refresh()
    },
    onError: (error) => message.error(getErrorMessage(error, '保存失败')),
  })

  const deleteMut = useMutation({
    mutationFn: userApi.delete,
    onSuccess: () => {
      message.success('用户已停用')
      refresh()
    },
    onError: (error) => message.error(getErrorMessage(error, '操作失败')),
  })

  const resetPwdMut = useMutation({
    mutationFn: ({ id, pwd }: { id: string; pwd: string }) => userApi.resetPassword(id, pwd),
    onSuccess: () => {
      message.success('密码已重置')
      closeModal()
    },
    onError: (error) => message.error(getErrorMessage(error, '重置失败')),
  })

  function refresh() {
    setRefreshVersion((value) => value + 1)
  }

  function closeModal() {
    setModalMode(null)
    setCurrentUser(null)
    form.resetFields()
    pwdForm.resetFields()
  }

  async function openEdit(userId: string) {
    const detail = await userApi.get(userId)
    setCurrentUser(detail)
    form.setFieldsValue(detail)
    setModalMode('edit')
  }

  function openCreate() {
    form.resetFields()
    form.setFieldsValue({ status: '启用', menuRights: '' })
    setModalMode('create')
  }

  function openResetPwd(user: UserListItem) {
    setCurrentUser({ userId: user.userId })
    pwdForm.resetFields()
    setModalMode('resetPwd')
  }

  async function handleFormSubmit() {
    const values = await form.validateFields()
    if (modalMode === 'create') {
      createMut.mutate(values)
    } else if (modalMode === 'edit' && currentUser) {
      const rest = { ...values }
      delete rest.userId
      delete rest.password
      updateMut.mutate({ id: currentUser.userId!, data: rest })
    }
  }

  async function handleResetPwd() {
    const { newPassword } = await pwdForm.validateFields()
    resetPwdMut.mutate({ id: currentUser!.userId!, pwd: newPassword })
  }

  const colDefs: ColDef<UserGridRow>[] = [
    { field: 'userId', headerName: '编号', width: 100, pinned: 'left' },
    { field: 'userName', headerName: '姓名', width: 120 },
    {
      field: 'job',
      headerName: '职务',
      width: 180,
      valueFormatter: (p) => JOB_OPTIONS.find((item) => item.value === p.value)?.label ?? (p.value ?? ''),
    },
    { field: 'deptName', headerName: '部门', flex: 1, minWidth: 160 },
    {
      field: 'status',
      headerName: '状态',
      width: 92,
      cellRenderer: (p: { value?: string }) => (
        <Tag className={`admin-status-tag ${getUserStatusTone(p.value)}`}>{p.value ?? '-'}</Tag>
      ),
    },
    {
      headerName: '操作',
      colId: '__actions__',
      width: 132,
      minWidth: 132,
      pinned: 'right',
      sortable: false,
      resizable: false,
      suppressMovable: true,
      suppressSizeToFit: true,
      cellRenderer: (p: { data?: UserGridRow }) => {
        const user = p.data
        if (!user) return null

        return (
          <Space size={8} className="admin-row-actions">
            <Tooltip title="编辑">
              <Button size="small" icon={<EditOutlined />} onClick={() => openEdit(user.userId)} />
            </Tooltip>
            <Tooltip title="重置密码">
              <Button size="small" icon={<KeyOutlined />} onClick={() => openResetPwd(user)} />
            </Tooltip>
            <Tooltip title="停用用户">
              <Popconfirm
                title={`确认停用“${user.userName}”？`}
                onConfirm={() => deleteMut.mutate(user.userId)}
                okText="停用"
                cancelText="取消"
              >
                <Button size="small" danger icon={<DeleteOutlined />} />
              </Popconfirm>
            </Tooltip>
          </Space>
        )
      },
    },
  ]

  const statusFilter = (
    <Select
      placeholder="状态筛选"
      allowClear
      size="small"
      style={{ width: 110 }}
      value={filterStatus}
      onChange={(value) => setFilterStatus(value)}
    >
      {STATUS_OPTIONS.map((option) => (
        <Option key={option.value} value={option.value}>
          {option.label}
        </Option>
      ))}
    </Select>
  )

  return (
    <>
      <BillListPage<UserGridRow>
        title="用户管理"
        formName="用户管理"
        showDateFilter={false}
        fetchData={async (params) => {
          const result = await userApi.list({
            page: params.page,
            pageSize: params.pageSize,
            search: params.search as string,
            status: filterStatus,
          })
          return { items: result.items, total: result.total }
        }}
        columnDefs={colDefs}
        rowIdField="userId"
        extraFilters={statusFilter}
        filterKey={`${String(filterStatus)}-${refreshVersion}`}
        onNew={openCreate}
      />

      <Modal
        open={modalMode === 'create' || modalMode === 'edit'}
        title={modalMode === 'create' ? '新增用户' : '编辑用户'}
        onCancel={closeModal}
        onOk={handleFormSubmit}
        confirmLoading={createMut.isPending || updateMut.isPending}
        width={680}
        destroyOnClose
      >
        <Form form={form} layout="vertical" style={{ marginTop: 16 }}>
          <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: '0 16px' }}>
            <Form.Item
              name="userId"
              label="用户编号"
              rules={[
                { required: true, message: '请输入用户编号' },
                { max: 5, message: '编号最长 5 位' },
              ]}
            >
              <Input disabled={modalMode === 'edit'} placeholder="最长 5 位" />
            </Form.Item>

            <Form.Item
              name="userName"
              label="姓名"
              rules={[{ required: true, message: '请输入姓名' }]}
            >
              <Input />
            </Form.Item>

            {modalMode === 'create' && (
              <Form.Item
                name="password"
                label="初始密码"
                rules={[
                  { required: true, message: '请设置初始密码' },
                  { min: 4, message: '密码至少 4 位' },
                ]}
              >
                <Input.Password />
              </Form.Item>
            )}

            <Form.Item name="job" label="职务角色">
              <Select placeholder="请选择角色" allowClear>
                {JOB_OPTIONS.map((option) => (
                  <Option key={option.value} value={option.value}>
                    {option.label}
                  </Option>
                ))}
              </Select>
            </Form.Item>

            <Form.Item name="deptCode" label="部门">
              <Select
                placeholder="请选择部门"
                allowClear
                showSearch
                filterOption={(input, option) =>
                  String(option?.children ?? '').toLowerCase().includes(input.toLowerCase())
                }
                onChange={(value) => {
                  const dept = depts.find((item) => item.code === value)
                  form.setFieldValue('deptName', dept?.name ?? '')
                }}
              >
                {depts.map((dept) => (
                  <Option key={dept.code} value={dept.code}>
                    {dept.code} - {dept.name}
                  </Option>
                ))}
              </Select>
            </Form.Item>
            <Form.Item name="deptName" hidden>
              <Input />
            </Form.Item>

            <Form.Item name="status" label="状态">
              <Select>
                {STATUS_OPTIONS.map((option) => (
                  <Option key={option.value} value={option.value}>
                    {option.label}
                  </Option>
                ))}
              </Select>
            </Form.Item>

            <Form.Item name="phone" label="电话">
              <Input />
            </Form.Item>
            <Form.Item name="email" label="邮箱">
              <Input />
            </Form.Item>
            <Form.Item name="bindFactory" label="所属工厂">
              <Input />
            </Form.Item>
            <Form.Item name="companyCode" label="所属公司">
              <Input />
            </Form.Item>
          </div>

          <Form.Item
            name="menuRights"
            label={
              <span>
                菜单权限{' '}
                <Typography.Text type="secondary" style={{ fontSize: 12 }}>
                  （填 `AllMenu` 表示全部权限，或填写具体权限键名）
                </Typography.Text>
              </span>
            }
          >
            <Input.TextArea rows={3} placeholder="AllMenu 或 ;SalesContract;PurchaseOrder;" />
          </Form.Item>

          <Form.Item
            name="khJcList"
            label={
              <span>
                客户范围{' '}
                <Typography.Text type="secondary" style={{ fontSize: 12 }}>
                  （留空表示可访问全部客户）
                </Typography.Text>
              </span>
            }
          >
            <Input.TextArea rows={2} placeholder="客户简称列表，用分号分隔" />
          </Form.Item>
        </Form>
      </Modal>

      <Modal
        open={modalMode === 'resetPwd'}
        title={`重置密码 - ${currentUser?.userId ?? ''}`}
        onCancel={closeModal}
        onOk={handleResetPwd}
        confirmLoading={resetPwdMut.isPending}
        destroyOnClose
      >
        <Form form={pwdForm} layout="vertical" style={{ marginTop: 16 }}>
          <Form.Item
            name="newPassword"
            label="新密码"
            rules={[
              { required: true, message: '请输入新密码' },
              { min: 4, message: '至少 4 位' },
            ]}
          >
            <Input.Password />
          </Form.Item>
          <Form.Item
            name="confirmPassword"
            label="确认新密码"
            dependencies={['newPassword']}
            rules={[
              { required: true, message: '请再次输入新密码' },
              ({ getFieldValue }) => ({
                validator(_, value) {
                  if (!value || getFieldValue('newPassword') === value) return Promise.resolve()
                  return Promise.reject(new Error('两次密码输入不一致'))
                },
              }),
            ]}
          >
            <Input.Password />
          </Form.Item>
        </Form>
      </Modal>
    </>
  )
}
