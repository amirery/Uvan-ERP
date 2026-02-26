import apiClient from './client'

export interface PageResult<T> { items: T[]; total: number }

export interface PayrecListItem {
  付款编号: string
  日期?: string
  账目类别: string
  结算单位?: string
  摘要?: string
  金额?: number
  币别?: string
  付款方式?: string
  签审状态?: string
  业务员名称?: string
}

export interface PayrecDetailDto {
  付款编号: string
  日期?: string
  账目类别: string
  订单号?: string
  凭证号?: string
  摘要?: string
  实际收款人?: string
  结算单位?: string
  币别?: string
  金额?: number
  款项类别?: string
  付款银行?: string
  付款人?: string
  付款方式?: string
  发票号码?: string
  备注?: string
  部门名称?: string
  业务员名称?: string
  签审状态?: string
}

export interface SavePayrecRequest {
  日期?: string
  账目类别: string
  订单号?: string
  凭证号?: string
  摘要?: string
  实际收款人?: string
  结算单位?: string
  币别?: string
  金额?: number
  款项类别?: string
  付款银行?: string
  付款人?: string
  付款方式?: string
  发票号码?: string
  备注?: string
  部门名称?: string
  业务员名称?: string
}

export const payrecApi = {
  list: (p: { page: number; pageSize: number; search?: string }) =>
    apiClient.get<PageResult<PayrecListItem>>('/payrec', { params: p }).then(r => r.data),
  get: (no: string) =>
    apiClient.get<PayrecDetailDto>(`/payrec/${encodeURIComponent(no)}`).then(r => r.data),
  nextNo: () => apiClient.get<string>('/payrec/next-no').then(r => r.data),
  create: (req: SavePayrecRequest) =>
    apiClient.post<{ no: string }>('/payrec', req).then(r => r.data),
  update: (no: string, req: SavePayrecRequest) =>
    apiClient.put(`/payrec/${encodeURIComponent(no)}`, req),
  delete: (no: string) =>
    apiClient.delete(`/payrec/${encodeURIComponent(no)}`),
}
