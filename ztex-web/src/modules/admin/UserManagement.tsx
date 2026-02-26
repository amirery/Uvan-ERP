import { useState, useRef } from 'react';
import {
  Button, Space, Tag, Popconfirm, Modal, Form, Input, Select,
  message, Typography, Tooltip,
} from 'antd';
import {
  PlusOutlined, EditOutlined, DeleteOutlined, KeyOutlined, ReloadOutlined,
} from '@ant-design/icons';
import { useQuery, useMutation } from '@tanstack/react-query';
import { AgGridReact } from 'ag-grid-react';
import type { ColDef, IGetRowsParams } from 'ag-grid-community';
import { userApi, deptApi, type UserDetail, type UserListItem } from '@/api/users';

const { Title } = Typography;
const { Option } = Select;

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
];

const STATUS_OPTIONS = [
  { value: '启用', label: '启用' },
  { value: '停用', label: '停用' },
];

type ModalMode = 'create' | 'edit' | 'resetPwd' | null;

export default function UserManagement() {
  const gridRef = useRef<AgGridReact>(null);

  const [modalMode, setModalMode] = useState<ModalMode>(null);
  const [currentUser, setCurrentUser] = useState<Partial<UserDetail> | null>(null);
  const [searchText, setSearchText] = useState('');
  const [filterStatus, setFilterStatus] = useState<string | undefined>();

  const [form] = Form.useForm();
  const [pwdForm] = Form.useForm();

  const { data: depts = [] } = useQuery({
    queryKey: ['depts'],
    queryFn: () => deptApi.list(),
    staleTime: 5 * 60 * 1000,
  });

  const createMut = useMutation({
    mutationFn: userApi.create,
    onSuccess: () => { message.success('用户已创建'); closeModal(); refreshGrid(); },
    onError: (e: any) => message.error(e.response?.data?.message ?? '创建失败'),
  });

  const updateMut = useMutation({
    mutationFn: ({ id, data }: { id: string; data: any }) => userApi.update(id, data),
    onSuccess: () => { message.success('保存成功'); closeModal(); refreshGrid(); },
    onError: (e: any) => message.error(e.response?.data?.message ?? '保存失败'),
  });

  const deleteMut = useMutation({
    mutationFn: userApi.delete,
    onSuccess: () => { message.success('已停用'); refreshGrid(); },
    onError: (e: any) => message.error(e.response?.data?.message ?? '操作失败'),
  });

  const resetPwdMut = useMutation({
    mutationFn: ({ id, pwd }: { id: string; pwd: string }) => userApi.resetPassword(id, pwd),
    onSuccess: () => { message.success('密码已重置'); closeModal(); },
    onError: (e: any) => message.error(e.response?.data?.message ?? '重置失败'),
  });

  function refreshGrid() {
    gridRef.current?.api?.refreshInfiniteCache();
  }

  function closeModal() {
    setModalMode(null);
    setCurrentUser(null);
    form.resetFields();
    pwdForm.resetFields();
  }

  async function openEdit(userId: string) {
    const detail = await userApi.get(userId);
    setCurrentUser(detail);
    form.setFieldsValue(detail);
    setModalMode('edit');
  }

  function openCreate() {
    form.resetFields();
    form.setFieldsValue({ status: '启用', menuRights: '' });
    setModalMode('create');
  }

  function openResetPwd(user: UserListItem) {
    setCurrentUser({ userId: user.userId });
    pwdForm.resetFields();
    setModalMode('resetPwd');
  }

  async function handleFormSubmit() {
    const values = await form.validateFields();
    if (modalMode === 'create') {
      createMut.mutate(values);
    } else if (modalMode === 'edit' && currentUser) {
      const { userId: _id, password: _pw, ...rest } = values;
      updateMut.mutate({ id: currentUser.userId!, data: rest });
    }
  }

  async function handleResetPwd() {
    const { newPassword } = await pwdForm.validateFields();
    resetPwdMut.mutate({ id: currentUser!.userId!, pwd: newPassword });
  }

  const colDefs: ColDef<UserListItem>[] = [
    { field: 'userId', headerName: '编号', width: 90, pinned: 'left' },
    { field: 'userName', headerName: '姓名', width: 110 },
    {
      field: 'job', headerName: '职务', width: 140,
      valueFormatter: p => JOB_OPTIONS.find(o => o.value === p.value)?.label ?? (p.value ?? ''),
    },
    { field: 'deptName', headerName: '部门', flex: 1, minWidth: 120 },
    {
      field: 'status', headerName: '状态', width: 80,
      cellRenderer: (p: any) => (
        <Tag color={p.value === '启用' ? 'success' : 'default'}>{p.value ?? '-'}</Tag>
      ),
    },
    {
      headerName: '操作', width: 160, pinned: 'right', sortable: false,
      cellRenderer: (p: any) => {
        const user: UserListItem = p.data;
        if (!user) return null;
        return (
          <Space size={4}>
            <Tooltip title="编辑">
              <Button size="small" icon={<EditOutlined />} onClick={() => openEdit(user.userId)} />
            </Tooltip>
            <Tooltip title="重置密码">
              <Button size="small" icon={<KeyOutlined />} onClick={() => openResetPwd(user)} />
            </Tooltip>
            <Tooltip title="停用用户">
              <Popconfirm
                title={`确认停用 "${user.userName}"？`}
                onConfirm={() => deleteMut.mutate(user.userId)}
                okText="停用" cancelText="取消"
              >
                <Button size="small" danger icon={<DeleteOutlined />} />
              </Popconfirm>
            </Tooltip>
          </Space>
        );
      },
    },
  ];

  const datasource = {
    getRows: async (params: IGetRowsParams) => {
      const page = Math.floor(params.startRow / 20) + 1;
      try {
        const result = await userApi.list({
          page, pageSize: 20,
          search: searchText || undefined,
          status: filterStatus,
        });
        params.successCallback(result.items, result.total);
      } catch {
        params.failCallback();
      }
    },
  };

  return (
    <div style={{ height: '100%', display: 'flex', flexDirection: 'column', gap: 12 }}>
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
        <Title level={4} style={{ margin: 0 }}>用户管理</Title>
        <Space>
          <Input.Search
            placeholder="搜索编号/姓名"
            allowClear
            style={{ width: 200 }}
            onSearch={v => { setSearchText(v); setTimeout(refreshGrid, 0); }}
          />
          <Select
            placeholder="状态筛选"
            allowClear
            style={{ width: 100 }}
            onChange={v => { setFilterStatus(v); setTimeout(refreshGrid, 0); }}
          >
            {STATUS_OPTIONS.map(o => <Option key={o.value} value={o.value}>{o.label}</Option>)}
          </Select>
          <Button icon={<ReloadOutlined />} onClick={refreshGrid}>刷新</Button>
          <Button type="primary" icon={<PlusOutlined />} onClick={openCreate}>新增用户</Button>
        </Space>
      </div>

      <div className="ag-theme-alpine" style={{ flex: 1, minHeight: 400 }}>
        <AgGridReact
          ref={gridRef}
          columnDefs={colDefs}
          rowModelType="infinite"
          datasource={datasource}
          cacheBlockSize={20}
          maxBlocksInCache={10}
          rowHeight={36}
          headerHeight={38}
          defaultColDef={{ sortable: true, resizable: true }}
          overlayNoRowsTemplate="<span>暂无用户数据</span>"
        />
      </div>

      {/* Create / Edit Modal */}
      <Modal
        open={modalMode === 'create' || modalMode === 'edit'}
        title={modalMode === 'create' ? '新增用户' : '编辑用户'}
        onCancel={closeModal}
        onOk={handleFormSubmit}
        confirmLoading={createMut.isPending || updateMut.isPending}
        width={640}
        destroyOnClose
      >
        <Form form={form} layout="vertical" style={{ marginTop: 16 }}>
          <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: '0 16px' }}>
            <Form.Item
              name="userId" label="用户编号"
              rules={[{ required: true, message: '请输入用户编号' }, { max: 5, message: '编号最长5位' }]}
            >
              <Input disabled={modalMode === 'edit'} placeholder="最长5位" />
            </Form.Item>

            <Form.Item
              name="userName" label="姓名"
              rules={[{ required: true, message: '请输入姓名' }]}
            >
              <Input />
            </Form.Item>

            {modalMode === 'create' && (
              <Form.Item
                name="password" label="初始密码"
                rules={[{ required: true, message: '请设置初始密码' }, { min: 4 }]}
              >
                <Input.Password />
              </Form.Item>
            )}

            <Form.Item name="job" label="职务角色">
              <Select placeholder="请选择角色" allowClear>
                {JOB_OPTIONS.map(o => <Option key={o.value} value={o.value}>{o.label}</Option>)}
              </Select>
            </Form.Item>

            <Form.Item name="deptCode" label="部门">
              <Select
                placeholder="请选择部门"
                allowClear showSearch
                filterOption={(input, option) =>
                  String(option?.children ?? '').toLowerCase().includes(input.toLowerCase())
                }
                onChange={val => {
                  const dept = depts.find(d => d.code === val);
                  form.setFieldValue('deptName', dept?.name ?? '');
                }}
              >
                {depts.map(d => (
                  <Option key={d.code} value={d.code}>{d.code} - {d.name}</Option>
                ))}
              </Select>
            </Form.Item>
            <Form.Item name="deptName" hidden><Input /></Form.Item>

            <Form.Item name="status" label="状态">
              <Select>
                {STATUS_OPTIONS.map(o => <Option key={o.value} value={o.value}>{o.label}</Option>)}
              </Select>
            </Form.Item>

            <Form.Item name="phone" label="电话"><Input /></Form.Item>
            <Form.Item name="email" label="邮箱"><Input /></Form.Item>
            <Form.Item name="bindFactory" label="所属工厂"><Input /></Form.Item>
            <Form.Item name="companyCode" label="所属公司"><Input /></Form.Item>
          </div>

          <Form.Item
            name="menuRights"
            label={
              <span>
                菜单权限{' '}
                <Typography.Text type="secondary" style={{ fontSize: 12 }}>
                  （填 AllMenu 表示全部权限，或填具体权限键名）
                </Typography.Text>
              </span>
            }
          >
            <Input.TextArea rows={3} placeholder="AllMenu  或  ;SalesContract;PurchaseOrder;" />
          </Form.Item>

          <Form.Item
            name="khJcList"
            label={
              <span>
                客户范围{' '}
                <Typography.Text type="secondary" style={{ fontSize: 12 }}>
                  （留空 = 可访问全部客户）
                </Typography.Text>
              </span>
            }
          >
            <Input.TextArea rows={2} placeholder="客户简称列表，分号分隔" />
          </Form.Item>
        </Form>
      </Modal>

      {/* Reset Password Modal */}
      <Modal
        open={modalMode === 'resetPwd'}
        title={`重置密码 — ${currentUser?.userId ?? ''}`}
        onCancel={closeModal}
        onOk={handleResetPwd}
        confirmLoading={resetPwdMut.isPending}
        destroyOnClose
      >
        <Form form={pwdForm} layout="vertical" style={{ marginTop: 16 }}>
          <Form.Item
            name="newPassword" label="新密码"
            rules={[{ required: true }, { min: 4, message: '至少4位' }]}
          >
            <Input.Password />
          </Form.Item>
          <Form.Item
            name="confirmPassword" label="确认新密码"
            dependencies={['newPassword']}
            rules={[
              { required: true },
              ({ getFieldValue }) => ({
                validator(_, value) {
                  if (!value || getFieldValue('newPassword') === value) return Promise.resolve();
                  return Promise.reject(new Error('两次密码不一致'));
                },
              }),
            ]}
          >
            <Input.Password />
          </Form.Item>
        </Form>
      </Modal>
    </div>
  );
}
