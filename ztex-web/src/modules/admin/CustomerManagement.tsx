import { useState } from 'react'
import {
  Button,
  Form,
  Input,
  Modal,
  Popconfirm,
  Select,
  Space,
  Tabs,
  Tag,
  Tooltip,
  message,
} from 'antd'
import {
  CheckCircleOutlined,
  EditOutlined,
  StopOutlined,
} from '@ant-design/icons'
import { useMutation } from '@tanstack/react-query'
import type { ColDef } from 'ag-grid-community'
import type { AxiosError } from 'axios'
import BillListPage from '@/components/base/BillListPage'
import { customerApi, type CustomerListItem, type SaveCustomerRequest } from '@/api/customers'

type CustomerGridRow = CustomerListItem

const { Option } = Select

const CUSTOMER_TYPE_OPTIONS = ['外贸', '内贸', '代理', '其他']

type ModalMode = 'create' | 'edit' | null

function getErrorMessage(error: unknown, fallback: string) {
  const axiosError = error as AxiosError<{ message?: string }>
  return axiosError.response?.data?.message ?? fallback
}

export default function CustomerManagement() {
  const [modalMode, setModalMode] = useState<ModalMode>(null)
  const [currentId, setCurrentId] = useState<string | null>(null)
  const [filterType, setFilterType] = useState<string | undefined>()
  const [refreshVersion, setRefreshVersion] = useState(0)
  const [form] = Form.useForm()

  const createMut = useMutation({
    mutationFn: customerApi.create,
    onSuccess: () => {
      message.success('客户已创建')
      closeModal()
      refresh()
    },
    onError: (error) => message.error(getErrorMessage(error, '创建失败')),
  })

  const updateMut = useMutation({
    mutationFn: ({ id, data }: { id: string; data: SaveCustomerRequest }) =>
      customerApi.update(id, data),
    onSuccess: () => {
      message.success('保存成功')
      closeModal()
      refresh()
    },
    onError: (error) => message.error(getErrorMessage(error, '保存失败')),
  })

  const toggleMut = useMutation({
    mutationFn: ({ id, disabled }: { id: string; disabled: boolean }) =>
      customerApi.toggleDisabled(id, disabled),
    onSuccess: () => {
      message.success('操作成功')
      refresh()
    },
    onError: () => message.error('操作失败'),
  })

  function refresh() {
    setRefreshVersion((value) => value + 1)
  }

  function closeModal() {
    setModalMode(null)
    setCurrentId(null)
    form.resetFields()
  }

  async function openEdit(customerNo: string) {
    const detail = await customerApi.get(customerNo)
    setCurrentId(customerNo)
    form.setFieldsValue(detail)
    setModalMode('edit')
  }

  function openCreate() {
    form.resetFields()
    setModalMode('create')
  }

  async function handleSubmit() {
    const values = await form.validateFields()
    if (modalMode === 'create') {
      createMut.mutate(values)
    } else if (currentId) {
      updateMut.mutate({ id: currentId, data: values })
    }
  }

  const colDefs: ColDef<CustomerGridRow>[] = [
    { field: 'customerNo', headerName: '客户编号', width: 110, pinned: 'left' },
    { field: 'shortName', headerName: '简称', width: 130 },
    { field: 'fullName', headerName: '全称', flex: 1, minWidth: 220 },
    { field: 'type', headerName: '类型', width: 90 },
    { field: 'country', headerName: '国别', width: 90 },
    { field: 'contact', headerName: '联系人', width: 110 },
    { field: 'phone', headerName: '电话', width: 150 },
    {
      field: 'disabled',
      headerName: '状态',
      width: 92,
      cellRenderer: (p: { value?: boolean }) => (
        <Tag className={`admin-status-tag ${p.value ? 'is-inactive' : 'is-active'}`}>
          {p.value ? '停用' : '启用'}
        </Tag>
      ),
    },
    {
      headerName: '操作',
      colId: '__actions__',
      width: 96,
      minWidth: 96,
      pinned: 'right',
      sortable: false,
      resizable: false,
      suppressMovable: true,
      suppressSizeToFit: true,
      cellRenderer: (p: { data?: CustomerGridRow }) => {
        const customer = p.data
        if (!customer) return null

        return (
          <Space size={8} className="admin-row-actions">
            <Tooltip title="编辑">
              <Button size="small" icon={<EditOutlined />} onClick={() => openEdit(customer.customerNo)} />
            </Tooltip>
            <Tooltip title={customer.disabled ? '启用' : '停用'}>
              <Popconfirm
                title={`确认${customer.disabled ? '启用' : '停用'}客户“${customer.shortName ?? customer.customerNo}”？`}
                onConfirm={() =>
                  toggleMut.mutate({ id: customer.customerNo, disabled: !customer.disabled })
                }
                okText="确认"
                cancelText="取消"
              >
                <Button
                  size="small"
                  danger={!customer.disabled}
                  icon={customer.disabled ? <CheckCircleOutlined /> : <StopOutlined />}
                />
              </Popconfirm>
            </Tooltip>
          </Space>
        )
      },
    },
  ]

  const typeFilter = (
    <Select
      placeholder="客户类型"
      allowClear
      size="small"
      style={{ width: 110 }}
      value={filterType}
      onChange={(value) => setFilterType(value)}
    >
      {CUSTOMER_TYPE_OPTIONS.map((type) => (
        <Option key={type} value={type}>
          {type}
        </Option>
      ))}
    </Select>
  )

  return (
    <>
      <BillListPage<CustomerGridRow>
        title="客户管理"
        formName="客户管理"
        showDateFilter={false}
        fetchData={async (params) => {
          const result = await customerApi.list({
            page: params.page,
            pageSize: params.pageSize,
            search: params.search as string,
            type: filterType,
          })
          return { items: result.items, total: result.total }
        }}
        columnDefs={colDefs}
        rowIdField="customerNo"
        extraFilters={typeFilter}
        filterKey={`${String(filterType)}-${refreshVersion}`}
        onNew={openCreate}
      />

      <Modal
        open={modalMode !== null}
        title={modalMode === 'create' ? '新增客户' : '编辑客户'}
        onCancel={closeModal}
        onOk={handleSubmit}
        confirmLoading={createMut.isPending || updateMut.isPending}
        width={720}
        destroyOnClose
      >
        <Form form={form} layout="vertical" style={{ marginTop: 16 }}>
          <Tabs
            items={[
              {
                key: 'basic',
                label: '基本信息',
                children: (
                  <>
                    <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: '0 16px' }}>
                      <Form.Item
                        name="customerNo"
                        label="客户编号"
                        rules={[{ required: true, message: '请输入客户编号' }]}
                      >
                        <Input disabled={modalMode === 'edit'} />
                      </Form.Item>
                      <Form.Item
                        name="shortName"
                        label="客户简称"
                        rules={[{ required: true, message: '请输入客户简称' }]}
                      >
                        <Input />
                      </Form.Item>
                      <Form.Item name="fullName" label="客户全称">
                        <Input />
                      </Form.Item>
                      <Form.Item name="englishName" label="英文名称">
                        <Input />
                      </Form.Item>
                      <Form.Item name="type" label="客户类型">
                        <Select allowClear>
                          {CUSTOMER_TYPE_OPTIONS.map((type) => (
                            <Option key={type} value={type}>
                              {type}
                            </Option>
                          ))}
                        </Select>
                      </Form.Item>
                      <Form.Item name="country" label="国别/地区">
                        <Input />
                      </Form.Item>
                      <Form.Item name="contact" label="联系人">
                        <Input />
                      </Form.Item>
                      <Form.Item name="phone" label="电话">
                        <Input />
                      </Form.Item>
                      <Form.Item name="fax" label="传真">
                        <Input />
                      </Form.Item>
                      <Form.Item name="mobile" label="移动电话">
                        <Input />
                      </Form.Item>
                      <Form.Item name="email" label="电子邮箱">
                        <Input />
                      </Form.Item>
                      <Form.Item name="website" label="网址">
                        <Input />
                      </Form.Item>
                    </div>
                    <Form.Item name="address" label="地址">
                      <Input />
                    </Form.Item>
                    <Form.Item name="englishAddress" label="英文地址">
                      <Input />
                    </Form.Item>
                  </>
                ),
              },
              {
                key: 'finance',
                label: '财务信息',
                children: (
                  <>
                    <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: '0 16px' }}>
                      <Form.Item name="legalRep" label="法定代表人">
                        <Input />
                      </Form.Item>
                      <Form.Item name="bank" label="开户银行">
                        <Input />
                      </Form.Item>
                      <Form.Item name="bankAccount" label="银行账号">
                        <Input />
                      </Form.Item>
                      <Form.Item name="postCode" label="邮编">
                        <Input />
                      </Form.Item>
                    </div>
                    <Form.Item name="remark" label="备注">
                      <Input.TextArea rows={3} />
                    </Form.Item>
                  </>
                ),
              },
            ]}
          />
        </Form>
      </Modal>
    </>
  )
}
