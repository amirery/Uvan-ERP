import apiClient from './client'

export interface SystemInfo {
  server: string
  database: string
  version: string
  copyright: string
}

export const systemApi = {
  info: () => apiClient.get<SystemInfo>('/system/info').then(r => r.data),
}
