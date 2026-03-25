import { useEffect, useState } from 'react'
import { Button, Form, Input, Checkbox, Typography, Divider, message, Spin, Space, Tag, Popconfirm } from 'antd'
import { gsthApi, type GsthListItem, type GsthDetailDto } from '@/api/gsth'

const { Title } = Typography

function GsthForm({ data, onSave, saving }: { data: GsthDetailDto | null; onSave: (v: any) => void; saving: boolean }) {
  const [form] = Form.useForm()
  useEffect(() => { if (data) form.setFieldsValue(data) }, [data])
  return (
    <Form form={form} layout="vertical" size="small" onFinish={onSave}>
      <Title level={5} style={{ marginTop: 0 }}>基本信息</Title>
      <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
        <Form.Item name="简码" label="简码"><Input /></Form.Item>
        <Form.Item name="简称" label="简称"><Input /></Form.Item>
        <Form.Item name="类型" label="类型"><Input /></Form.Item>
        <Form.Item name="默认" valuePropName="checked" label=" "><Checkbox>设为默认</Checkbox></Form.Item>
        <Form.Item name="中文名称" label="中文名称" style={{ gridColumn: 'span 2' }}><Input /></Form.Item>
        <Form.Item name="英文名称" label="英文名称" style={{ gridColumn: 'span 2' }}><Input /></Form.Item>
        <Form.Item name="英文全称" label="英文全称" style={{ gridColumn: 'span 4' }}><Input /></Form.Item>
        <Form.Item name="中文地址" label="中文地址" style={{ gridColumn: 'span 2' }}><Input /></Form.Item>
        <Form.Item name="英文地址" label="英文地址" style={{ gridColumn: 'span 2' }}><Input /></Form.Item>
      </div>
      <Divider style={{ margin: '8px 0' }} />
      <Title level={5}>联系信息</Title>
      <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
        <Form.Item name="法人代表" label="法人代表"><Input /></Form.Item>
        <Form.Item name="委托代理人" label="委托代理人"><Input /></Form.Item>
        <Form.Item name="总经理" label="总经理"><Input /></Form.Item>
        <Form.Item name="电话" label="电话"><Input /></Form.Item>
        <Form.Item name="传真" label="传真"><Input /></Form.Item>
        <Form.Item name="邮编" label="邮编"><Input /></Form.Item>
        <Form.Item name="公司网址" label="公司网址"><Input /></Form.Item>
        <Form.Item name="电子邮件" label="电子邮件"><Input /></Form.Item>
        <Form.Item name="公司代码" label="公司代码"><Input /></Form.Item>
        <Form.Item name="海关代码" label="海关代码"><Input /></Form.Item>
        <Form.Item name="税号" label="税号"><Input /></Form.Item>
      </div>
      <Divider style={{ margin: '8px 0' }} />
      <Title level={5}>银行信息</Title>
      <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: '0 16px' }}>
        <Form.Item name="开户银行" label="开户银行" style={{ gridColumn: 'span 2' }}><Input /></Form.Item>
        <Form.Item name="国内帐号" label="国内帐号" style={{ gridColumn: 'span 2' }}><Input /></Form.Item>
        <Form.Item name="国外开户银行" label="国外开户银行" style={{ gridColumn: 'span 2' }}><Input /></Form.Item>
        <Form.Item name="国外帐号" label="国外帐号" style={{ gridColumn: 'span 2' }}><Input /></Form.Item>
        <Form.Item name="开户行地址" label="开户行地址" style={{ gridColumn: 'span 2' }}><Input /></Form.Item>
        <Form.Item name="swifbic" label="SWIFT/BIC"><Input /></Form.Item>
        <Form.Item name="受益人资料" label="受益人资料" style={{ gridColumn: 'span 2' }}><Input /></Form.Item>
        <Form.Item name="受益人2" label="受益人2" style={{ gridColumn: 'span 2' }}><Input /></Form.Item>
      </div>
      <div style={{ marginTop: 12, textAlign: 'right' }}>
        <Button type="primary" htmlType="submit" loading={saving}>保存</Button>
      </div>
    </Form>
  )
}

export default function GsthPage() {
  const [list, setList] = useState<GsthListItem[]>([])
  const [selected, setSelected] = useState<GsthDetailDto | null>(null)
  const [loading, setLoading] = useState(false)
  const [saving, setSaving] = useState(false)
  const [creating, setCreating] = useState(false)

  async function loadList() {
    setLoading(true)
    try { setList(await gsthApi.list()) }
    catch { message.error('加载失败') }
    finally { setLoading(false) }
  }

  async function selectItem(id: number) {
    setCreating(false)
    try { setSelected(await gsthApi.get(id)) }
    catch { message.error('加载失败') }
  }

  useEffect(() => { loadList() }, [])

  async function handleSave(v: any) {
    setSaving(true)
    try {
      if (creating) {
        const d = await gsthApi.create(v)
        await loadList()
        setSelected(d)
        setCreating(false)
      } else if (selected) {
        const d = await gsthApi.update(selected.id, v)
        await loadList()
        setSelected(d)
      }
      message.success('已保存')
    } catch { message.error('保存失败') }
    finally { setSaving(false) }
  }

  async function handleDelete(id: number) {
    try {
      await gsthApi.delete(id)
      await loadList()
      if (selected?.id === id) setSelected(null)
      message.success('已删除')
    } catch { message.error('删除失败') }
  }

  return (
    <div style={{ display: 'flex', height: '100%', gap: 0 }}>
      {/* Left panel - company list */}
      <div style={{ width: 220, borderRight: '1px solid #f0f0f0', display: 'flex', flexDirection: 'column' }}>
        <div style={{ padding: '12px 12px 8px', fontWeight: 600, fontSize: 15, borderBottom: '1px solid #f0f0f0', display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
          公司抬头
          <Button size="small" type="primary" onClick={() => { setCreating(true); setSelected(null) }}>新增</Button>
        </div>
        {loading ? <Spin style={{ margin: 20 }} /> : (
          <div style={{ flex: 1, overflowY: 'auto' }}>
            {list.map(item => (
              <div key={item.id}
                onClick={() => selectItem(item.id)}
                style={{
                  padding: '8px 12px', cursor: 'pointer', borderBottom: '1px solid #fafafa',
                  background: selected?.id === item.id ? '#e6f4ff' : undefined,
                  display: 'flex', flexDirection: 'column', gap: 2,
                }}>
                <div style={{ display: 'flex', alignItems: 'center', gap: 6 }}>
                  <span style={{ fontWeight: 500, fontSize: 13 }}>{item.简称 || item.中文名称}</span>
                  {item.默认 && <Tag color="blue" style={{ fontSize: 10, padding: '0 4px' }}>默认</Tag>}
                </div>
                <span style={{ fontSize: 11, color: '#999' }}>{item.简码}</span>
                <Popconfirm title="确认删除?" onConfirm={e => { e?.stopPropagation(); handleDelete(item.id) }}>
                  <Button size="small" type="link" danger style={{ padding: 0, height: 'auto', fontSize: 11 }}
                    onClick={e => e.stopPropagation()}>删除</Button>
                </Popconfirm>
              </div>
            ))}
          </div>
        )}
      </div>
      {/* Right panel - edit form */}
      <div style={{ flex: 1, padding: 20, overflowY: 'auto' }}>
        {creating ? (
          <GsthForm data={null} onSave={handleSave} saving={saving} />
        ) : selected ? (
          <GsthForm key={selected.id} data={selected} onSave={handleSave} saving={saving} />
        ) : (
          <div style={{ color: '#999', textAlign: 'center', marginTop: 80 }}>请选择左侧公司，或新增</div>
        )}
      </div>
    </div>
  )
}
