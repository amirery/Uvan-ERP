import apiClient from './client'

export interface FcodeItem {
  id: number
  code: string | null
  name: string | null
  remark: string | null
}

export interface FcodeSaveRequest {
  code?: string
  name?: string
  remark?: string
}

export const fcodeApi = {
  types: () =>
    apiClient.get<string[]>('/fcode/types').then(r => r.data),
  list: (type: string) =>
    apiClient.get<FcodeItem[]>(`/fcode/${encodeURIComponent(type)}`).then(r => r.data),
  create: (type: string, data: FcodeSaveRequest) =>
    apiClient.post<FcodeItem>(`/fcode/${encodeURIComponent(type)}`, data).then(r => r.data),
  update: (type: string, id: number, data: FcodeSaveRequest) =>
    apiClient.put(`/fcode/${encodeURIComponent(type)}/${id}`, data),
  delete: (type: string, id: number) =>
    apiClient.delete(`/fcode/${encodeURIComponent(type)}/${id}`),
}
