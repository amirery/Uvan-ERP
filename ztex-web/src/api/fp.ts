import apiClient from './client'

export interface PageResult<T> { items: T[]; total: number }

export interface FpListItem {
  流水号: string
  制单日期?: string
  发票号码: string
  开票日期?: string
  客户简称?: string
  发票金额?: number
  税率?: number
  开票品名?: string
  签审状态?: string
  业务员名称?: string
}

export interface FpDetailDto {
  流水号: string
  制单日期?: string
  发票号码: string
  开票日期?: string
  客户简称?: string
  客户名称?: string
  开票品名?: string
  税率?: number
  发票金额?: number
  开票单位?: string
  收票人?: string
  经办人?: string
  订单号?: string
  备注?: string
  部门名称?: string
  业务员名称?: string
  签审状态?: string
}

export interface SaveFpRequest {
  制单日期?: string
  发票号码: string
  开票日期?: string
  客户简称?: string
  客户名称?: string
  开票品名?: string
  税率?: number
  发票金额?: number
  开票单位?: string
  收票人?: string
  经办人?: string
  订单号?: string
  备注?: string
  部门名称?: string
  业务员名称?: string
}

export const fpApi = {
  list: (p: { page: number; pageSize: number; search?: string }) =>
    apiClient.get<PageResult<FpListItem>>('/fp', { params: p }).then(r => r.data),
  get: (no: string) =>
    apiClient.get<FpDetailDto>(`/fp/${encodeURIComponent(no)}`).then(r => r.data),
  nextNo: () => apiClient.get<string>('/fp/next-no').then(r => r.data),
  create: (req: SaveFpRequest) =>
    apiClient.post<{ no: string }>('/fp', req).then(r => r.data),
  update: (no: string, req: SaveFpRequest) =>
    apiClient.put(`/fp/${encodeURIComponent(no)}`, req),
  delete: (no: string) =>
    apiClient.delete(`/fp/${encodeURIComponent(no)}`),
}
