import apiClient from './client'
import type { LoginRequest, LoginResponse } from '@/types/auth'

export const authApi = {
  /** 获取部门列表（公开接口） */
  depts: () =>
    apiClient.get<string[]>('/auth/depts').then((r) => r.data),

  /** 按部门获取用户列表（公开接口） */
  usersByDept: (dept: string) =>
    apiClient.get<{ userId: string; userName: string }[]>('/auth/users', { params: { dept } }).then((r) => r.data),

  login: (data: LoginRequest) =>
    apiClient.post<LoginResponse>('/auth/login', data).then((r) => r.data),

  logout: () =>
    apiClient.post('/auth/logout'),

  refresh: () =>
    apiClient.post<{ accessToken: string }>('/auth/refresh').then((r) => r.data),

  me: () =>
    apiClient.get<LoginResponse['user']>('/auth/me').then((r) => r.data),
}
