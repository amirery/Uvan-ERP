import apiClient from './client'

export interface DdpsbListItem {
  评审号: string
  日期?: string
  客户简称?: string
  客户订单号?: string
  产品名称?: string
  订单数量?: string
  客户要货日期?: string
  Pmc评审交期?: string
  业务员名称?: string
  签审状态?: string
  完成?: boolean
}

export interface DdpsbDetail {
  评审号: string
  日期?: string
  客户简称?: string
  客户订单号?: string
  产品名称?: string
  订单数量?: string
  评审确认日期?: string
  客户下单日期?: string
  客户要货日期?: string
  Pmc评审交期?: string
  Pmc签名?: string
  业务员名称?: string
  签审状态?: string
  部门名称?: string
  完成?: boolean
  提交?: boolean
}

export interface SaveDdpsbRequest {
  日期?: string
  客户简称?: string
  客户订单号?: string
  产品名称?: string
  订单数量?: string
  评审确认日期?: string
  客户下单日期?: string
  客户要货日期?: string
  Pmc评审交期?: string
  Pmc签名?: string
  业务员名称?: string
  部门名称?: string
}

export interface PageResult<T> {
  total: number
  items: T[]
}

export const ddpsbApi = {
  list: (params: {
    page: number
    pageSize: number
    search?: string
    completed?: boolean
  }) => apiClient.get<PageResult<DdpsbListItem>>('/ddpsb', { params }).then(r => r.data),

  get: (no: string) =>
    apiClient.get<DdpsbDetail>(`/ddpsb/${no}`).then(r => r.data),

  nextNo: () =>
    apiClient.get<{ no: string }>('/ddpsb/next-no').then(r => r.data.no),

  create: (data: SaveDdpsbRequest) =>
    apiClient.post<DdpsbDetail>('/ddpsb', data).then(r => r.data),

  update: (no: string, data: SaveDdpsbRequest) =>
    apiClient.put<DdpsbDetail>(`/ddpsb/${no}`, data).then(r => r.data),

  delete: (no: string) =>
    apiClient.delete(`/ddpsb/${no}`),
}
