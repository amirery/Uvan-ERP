import { useEffect, useState } from 'react'
import { useNavigate } from 'react-router-dom'
import { Button, Card, Select, Input, Typography } from 'antd'
import { LockOutlined } from '@ant-design/icons'
import { authApi } from '@/api/auth'
import { useAuthStore } from '@/store/authStore'

const { Title, Text } = Typography

const STORAGE_KEY = 'ztex-login-last'

interface LastLogin {
  dept: string
  userName: string
}

function getLastLogin(): LastLogin | null {
  try {
    const raw = localStorage.getItem(STORAGE_KEY)
    return raw ? JSON.parse(raw) : null
  } catch {
    return null
  }
}

function saveLastLogin(dept: string, userName: string) {
  localStorage.setItem(STORAGE_KEY, JSON.stringify({ dept, userName }))
}

export default function LoginPage() {
  const [loading, setLoading] = useState(false)
  const [depts, setDepts] = useState<string[]>([])
  const [users, setUsers] = useState<{ userId: string; userName: string }[]>([])
  const [selectedDept, setSelectedDept] = useState<string>()
  const [selectedUserId, setSelectedUserId] = useState<string>()
  const [password, setPassword] = useState('')
  const [error, setError] = useState('')
  const navigate = useNavigate()
  const setAuth = useAuthStore((s) => s.setAuth)

  // 加载部门列表
  useEffect(() => {
    authApi.depts().then((list) => {
      setDepts(list)
      if (list.length === 0) return
      const last = getLastLogin()
      const defaultDept = last && list.includes(last.dept) ? last.dept : list[0]
      setSelectedDept(defaultDept)
    })
  }, [])

  // 部门变化时加载用户列表
  useEffect(() => {
    if (!selectedDept) return
    setSelectedUserId(undefined)
    setPassword('')
    setError('')
    authApi.usersByDept(selectedDept).then((list) => {
      setUsers(list)
      const last = getLastLogin()
      if (last && last.dept === selectedDept) {
        const match = list.find((u) => u.userName === last.userName)
        if (match) setSelectedUserId(match.userId)
      }
    })
  }, [selectedDept])

  const handleLogin = async () => {
    if (!selectedUserId) { setError('请选择用户'); return }
    if (!password) { setError('请输入密码'); return }
    setError('')
    setLoading(true)
    try {
      const res = await authApi.login({ username: selectedUserId, password })
      const user = users.find((u) => u.userId === selectedUserId)
      saveLastLogin(selectedDept!, user?.userName ?? '')
      setAuth(res.user, res.accessToken)
      navigate('/', { replace: true })
    } catch {
      setError('密码错误')
    } finally {
      setLoading(false)
    }
  }

  const handleKeyDown = (e: React.KeyboardEvent) => {
    if (e.key === 'Enter') handleLogin()
  }

  return (
    <div
      style={{
        minHeight: '100vh',
        display: 'flex',
        alignItems: 'center',
        justifyContent: 'center',
        background: 'url(/海景沙滩.jpg) no-repeat center center / cover',
      }}
    >
      <Card style={{ width: 380, borderRadius: 8, boxShadow: '0 8px 32px rgba(0,0,0,0.2)' }}>
        <div style={{ textAlign: 'center', marginBottom: 32 }}>
          <Title level={3} style={{ color: '#1890ff', margin: 0 }}>
            ZTEX ERP
          </Title>
          <Text type="secondary">纺织服装管理系统</Text>
        </div>

        <div style={{ display: 'flex', flexDirection: 'column', gap: 16 }}>
          <Select
            size="large"
            placeholder="选择部门"
            value={selectedDept}
            onChange={(v) => setSelectedDept(v)}
            showSearch
            filterOption={(input, option) =>
              (option?.label as string ?? '').includes(input)
            }
            options={depts.map((d) => ({ label: d, value: d }))}
          />

          <Select
            size="large"
            placeholder="选择姓名"
            value={selectedUserId}
            onChange={(v) => { setSelectedUserId(v); setError(''); setPassword('') }}
            showSearch
            filterOption={(input, option) =>
              (option?.label as string ?? '').includes(input)
            }
            options={users.map((u) => ({ label: u.userName, value: u.userId }))}
          />

          <Input.Password
            size="large"
            prefix={<LockOutlined />}
            placeholder="密码"
            value={password}
            onChange={(e) => { setPassword(e.target.value); setError('') }}
            onKeyDown={handleKeyDown}
          />

          {error && (
            <div style={{ color: '#ff4d4f', fontSize: 14, marginTop: -8 }}>
              {error}
            </div>
          )}

          <Button type="primary" size="large" loading={loading} block onClick={handleLogin}>
            登 录
          </Button>
        </div>
      </Card>
    </div>
  )
}
