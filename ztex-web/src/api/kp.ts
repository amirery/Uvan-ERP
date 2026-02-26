import apiClient from './client'

export interface PageResult<T> { items: T[]; total: number }

export interface KpListItem {
  单据编号: string
  日期?: string
  结算单位?: string
  开票单位?: string
  发票号码?: string
  开票金额?: number
  开票品名?: string
  签审状态?: string
  业务员名称?: string
}

export interface KpDetailDto {
  单据编号: string
  日期?: string
  结算单位?: string
  开票单位?: string
  发票号码?: string
  开票日期?: string
  开票金额?: number
  开票品名?: string
  已付款金额?: number
  预付款?: number
  订单号?: string
  备注?: string
  部门名称?: string
  业务员名称?: string
  签审状态?: string
}

export interface SaveKpRequest {
  日期?: string
  结算单位?: string
  开票单位?: string
  发票号码?: string
  开票日期?: string
  开票金额?: number
  开票品名?: string
  已付款金额?: number
  预付款?: number
  订单号?: string
  备注?: string
  部门名称?: string
  业务员名称?: string
}

export const kpApi = {
  list: (p: { page: number; pageSize: number; search?: string }) =>
    apiClient.get<PageResult<KpListItem>>('/kp', { params: p }).then(r => r.data),
  get: (no: string) =>
    apiClient.get<KpDetailDto>(`/kp/${encodeURIComponent(no)}`).then(r => r.data),
  nextNo: () => apiClient.get<string>('/kp/next-no').then(r => r.data),
  create: (req: SaveKpRequest) =>
    apiClient.post<{ no: string }>('/kp', req).then(r => r.data),
  update: (no: string, req: SaveKpRequest) =>
    apiClient.put(`/kp/${encodeURIComponent(no)}`, req),
  delete: (no: string) =>
    apiClient.delete(`/kp/${encodeURIComponent(no)}`),
}
