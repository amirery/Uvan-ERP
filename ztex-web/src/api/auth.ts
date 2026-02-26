import apiClient from './client'
import type { LoginRequest, LoginResponse } from '@/types/auth'

export const authApi = {
  login: (data: LoginRequest) =>
    apiClient.post<LoginResponse>('/auth/login', data).then((r) => r.data),

  logout: () =>
    apiClient.post('/auth/logout'),

  refresh: () =>
    apiClient.post<{ accessToken: string }>('/auth/refresh').then((r) => r.data),

  me: () =>
    apiClient.get<LoginResponse['user']>('/auth/me').then((r) => r.data),
}
