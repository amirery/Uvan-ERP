import apiClient from './client'

export interface PageResult<T> {
  items: T[]
  total: number
}

export interface PmcItem {
  id: number
  订单号: string | null
  生产日期: string | null
  类型: string | null
  生产数量: number | null
  填报人: string | null
  填报时间: string | null
}

export interface SavePmcRequest {
  订单号?: string
  生产日期?: string
  类型?: string
  生产数量?: number
  填报人?: string
}

export const pmcApi = {
  list: (params: { page?: number; pageSize?: number; search?: string; type?: string }) =>
    apiClient.get<PageResult<PmcItem>>('/pmc', { params }).then((r) => r.data),
  get: (id: number) =>
    apiClient.get<PmcItem>(`/pmc/${id}`).then((r) => r.data),
  create: (data: SavePmcRequest) =>
    apiClient.post<PmcItem>('/pmc', data).then((r) => r.data),
  update: (id: number, data: SavePmcRequest) =>
    apiClient.put<PmcItem>(`/pmc/${id}`, data).then((r) => r.data),
  delete: (id: number) =>
    apiClient.delete(`/pmc/${id}`),
}
