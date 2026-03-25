import apiClient from './client'

export interface PageResult<T> {
  items: T[]
  total: number
}

export interface HxkListItem {
  花型编号: string
  类型: string | null
  花型中文名称: string | null
  花型英文名称: string | null
  客户简称: string | null
  花型类型: string | null
  印花方式: string | null
  印花工厂: string | null
  经纬向: string | null
  开版尺寸: string | null
  开版颜色: string | null
  是否开版: string | null
  开版时间: string | null
}

export interface SaveHxkRequest {
  类型?: string
  花型中文名称?: string
  花型英文名称?: string
  客户简称?: string
  花型类型?: string
  印花方式?: string
  印花工厂?: string
  经纬向?: string
  开版尺寸?: string
  开版颜色?: string
  是否开版?: string
  开版时间?: string
}

export const hxkApi = {
  list: (params: { page?: number; pageSize?: number; search?: string }) =>
    apiClient.get<PageResult<HxkListItem>>('/hxk', { params }).then(r => r.data),
  get: (no: string) =>
    apiClient.get<HxkListItem>(`/hxk/${encodeURIComponent(no)}`).then(r => r.data),
  nextNo: () =>
    apiClient.get<{ no: string }>('/hxk/next-no').then(r => r.data.no),
  create: (data: SaveHxkRequest) =>
    apiClient.post<HxkListItem>('/hxk', data).then(r => r.data),
  update: (no: string, data: SaveHxkRequest) =>
    apiClient.put<HxkListItem>(`/hxk/${encodeURIComponent(no)}`, data).then(r => r.data),
  delete: (no: string) =>
    apiClient.delete(`/hxk/${encodeURIComponent(no)}`),
}
