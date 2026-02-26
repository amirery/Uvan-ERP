import { useState, useRef } from 'react';
import {
  Button, Space, Tag, Popconfirm, Modal, Form, Input, Select,
  message, Typography, Tooltip, Tabs,
} from 'antd';
import {
  PlusOutlined, EditOutlined, StopOutlined, CheckCircleOutlined, ReloadOutlined,
} from '@ant-design/icons';
import { useMutation } from '@tanstack/react-query';
import { AgGridReact } from 'ag-grid-react';
import type { ColDef, IGetRowsParams } from 'ag-grid-community';
import { customerApi, type CustomerListItem } from '@/api/customers';

const { Title } = Typography;
const { Option } = Select;
const { TabPane } = Tabs;

type ModalMode = 'create' | 'edit' | null;

export default function CustomerManagement() {
  const gridRef = useRef<AgGridReact>(null);
  const [modalMode, setModalMode] = useState<ModalMode>(null);
  const [currentId, setCurrentId] = useState<string | null>(null);
  const [searchText, setSearchText] = useState('');
  const [filterType, setFilterType] = useState<string | undefined>();
  const [form] = Form.useForm();

  const createMut = useMutation({
    mutationFn: customerApi.create,
    onSuccess: () => { message.success('客户已创建'); closeModal(); refreshGrid(); },
    onError: (e: any) => message.error(e.response?.data?.message ?? '创建失败'),
  });

  const updateMut = useMutation({
    mutationFn: ({ id, data }: { id: string; data: any }) => customerApi.update(id, data),
    onSuccess: () => { message.success('保存成功'); closeModal(); refreshGrid(); },
    onError: (e: any) => message.error(e.response?.data?.message ?? '保存失败'),
  });

  const toggleMut = useMutation({
    mutationFn: ({ id, disabled }: { id: string; disabled: boolean }) =>
      customerApi.toggleDisabled(id, disabled),
    onSuccess: () => { message.success('操作成功'); refreshGrid(); },
    onError: () => message.error('操作失败'),
  });

  function refreshGrid() {
    gridRef.current?.api?.refreshInfiniteCache();
  }

  function closeModal() {
    setModalMode(null);
    setCurrentId(null);
    form.resetFields();
  }

  async function openEdit(customerNo: string) {
    const detail = await customerApi.get(customerNo);
    setCurrentId(customerNo);
    form.setFieldsValue(detail);
    setModalMode('edit');
  }

  function openCreate() {
    form.resetFields();
    setModalMode('create');
  }

  async function handleSubmit() {
    const values = await form.validateFields();
    if (modalMode === 'create') {
      createMut.mutate(values);
    } else if (currentId) {
      updateMut.mutate({ id: currentId, data: values });
    }
  }

  const colDefs: ColDef<CustomerListItem>[] = [
    { field: 'customerNo', headerName: '客户编号', width: 100, pinned: 'left' },
    { field: 'shortName', headerName: '简称', width: 120 },
    { field: 'fullName', headerName: '全称', flex: 1, minWidth: 160 },
    { field: 'type', headerName: '类型', width: 90 },
    { field: 'country', headerName: '国别', width: 80 },
    { field: 'contact', headerName: '联系人', width: 90 },
    { field: 'phone', headerName: '电话', width: 130 },
    {
      field: 'disabled', headerName: '状态', width: 75,
      cellRenderer: (p: any) => (
        <Tag color={p.value ? 'default' : 'success'}>
          {p.value ? '停用' : '启用'}
        </Tag>
      ),
    },
    {
      headerName: '操作', width: 130, pinned: 'right', sortable: false,
      cellRenderer: (p: any) => {
        const c: CustomerListItem = p.data;
        if (!c) return null;
        return (
          <Space size={4}>
            <Tooltip title="编辑">
              <Button size="small" icon={<EditOutlined />} onClick={() => openEdit(c.customerNo)} />
            </Tooltip>
            <Tooltip title={c.disabled ? '启用' : '停用'}>
              <Popconfirm
                title={`确认${c.disabled ? '启用' : '停用'}客户 "${c.shortName ?? c.customerNo}"？`}
                onConfirm={() => toggleMut.mutate({ id: c.customerNo, disabled: !c.disabled })}
                okText="确认" cancelText="取消"
              >
                <Button
                  size="small"
                  icon={c.disabled ? <CheckCircleOutlined /> : <StopOutlined />}
                  danger={!c.disabled}
                />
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
        const result = await customerApi.list({
          page, pageSize: 20,
          search: searchText || undefined,
          type: filterType,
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
        <Title level={4} style={{ margin: 0 }}>客户管理</Title>
        <Space>
          <Input.Search
            placeholder="搜索编号/简称/全称"
            allowClear style={{ width: 220 }}
            onSearch={v => { setSearchText(v); setTimeout(refreshGrid, 0); }}
          />
          <Select
            placeholder="客户类型"
            allowClear style={{ width: 110 }}
            onChange={v => { setFilterType(v); setTimeout(refreshGrid, 0); }}
          >
            {['外贸', '内贸', '代理', '其他'].map(t => (
              <Option key={t} value={t}>{t}</Option>
            ))}
          </Select>
          <Button icon={<ReloadOutlined />} onClick={refreshGrid}>刷新</Button>
          <Button type="primary" icon={<PlusOutlined />} onClick={openCreate}>新增客户</Button>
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
          overlayNoRowsTemplate="<span>暂无客户数据</span>"
        />
      </div>

      <Modal
        open={modalMode !== null}
        title={modalMode === 'create' ? '新增客户' : '编辑客户'}
        onCancel={closeModal}
        onOk={handleSubmit}
        confirmLoading={createMut.isPending || updateMut.isPending}
        width={700}
        destroyOnClose
      >
        <Form form={form} layout="vertical" style={{ marginTop: 16 }}>
          <Tabs defaultActiveKey="basic">
            <TabPane tab="基本信息" key="basic">
              <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: '0 16px' }}>
                <Form.Item
                  name="customerNo" label="客户编号"
                  rules={[{ required: true, message: '请输入客户编号' }]}
                >
                  <Input disabled={modalMode === 'edit'} />
                </Form.Item>
                <Form.Item name="shortName" label="客户简称"
                  rules={[{ required: true, message: '请输入客户简称' }]}>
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
                    {['外贸', '内贸', '代理', '其他'].map(t => (
                      <Option key={t} value={t}>{t}</Option>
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
                <Form.Item name="email" label="电子邮件">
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
            </TabPane>

            <TabPane tab="财务信息" key="finance">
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
            </TabPane>
          </Tabs>
        </Form>
      </Modal>
    </div>
  );
}
