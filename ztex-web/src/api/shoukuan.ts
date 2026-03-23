import apiClient from './client'

export interface ShoukuanListItem {
  收款编号: string
  日期?: string
  客户名称?: string
  账目类别?: string
  金额?: number
  币别?: string
  收款人?: string
  业务员名称?: string
  签审状态?: string
  完成?: boolean
}

export interface ShoukuanDetail {
  收款编号: string
  日期?: string
  账目类别?: string
  订单号?: string
  凭证号?: string
  摘要?: string
  收款方式?: string
  币别?: string
  金额?: number
  付款人?: string
  结算单位?: string
  收款人?: string
  收款银行?: string
  款项类别?: string
  备注?: string
  提交?: boolean
  签审状态?: string
  部门名称?: string
  业务员名称?: string
  客户名称?: string
  完成?: boolean
}

export interface SaveShoukuanRequest {
  日期?: string
  账目类别?: string
  订单号?: string
  凭证号?: string
  摘要?: string
  收款方式?: string
  币别?: string
  金额?: number
  付款人?: string
  结算单位?: string
  收款人?: string
  收款银行?: string
  款项类别?: string
  备注?: string
  部门名称?: string
  业务员名称?: string
  客户名称?: string
}

export interface PageResult<T> {
  total: number
  items: T[]
}

export const shoukuanApi = {
  list: (params: { page: number; pageSize: number; search?: string; completed?: boolean }) =>
    apiClient.get<PageResult<ShoukuanListItem>>('/shoukuan', { params }).then(r => r.data),
  get: (no: string) => apiClient.get<ShoukuanDetail>(`/shoukuan/${no}`).then(r => r.data),
  nextNo: () => apiClient.get<{ no: string }>('/shoukuan/next-no').then(r => r.data.no),
  create: (data: SaveShoukuanRequest) => apiClient.post<ShoukuanDetail>('/shoukuan', data).then(r => r.data),
  update: (no: string, data: SaveShoukuanRequest) => apiClient.put<ShoukuanDetail>(`/shoukuan/${no}`, data).then(r => r.data),
  delete: (no: string) => apiClient.delete(`/shoukuan/${no}`),
}
