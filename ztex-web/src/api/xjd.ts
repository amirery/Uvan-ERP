import apiClient from './client'

export interface XjdListItem {
  询价单号: string
  询价日期?: string
  客户简称?: string
  币别?: string
  合计数量?: number
  合计金额?: number
  是否完成?: boolean
  作废?: boolean
  业务员名称?: string
}

export interface XjdLineDto {
  id: number
  序号?: string
  产品编号?: string
  产品名称?: string
  产品规格?: string
  产品数量?: number
  单位?: string
  产品单价?: number
  金额?: number
  工厂询价?: number
  备注?: string
  交货时间?: string
}

export interface XjdDetail {
  询价单号: string
  询价日期?: string
  客户编号?: string
  客户简称?: string
  客户名称?: string
  价格条款?: string
  币别?: string
  备注?: string
  合计数量?: number
  合计金额?: number
  业务员编号?: string
  业务员名称?: string
  是否完成?: boolean
  作废?: boolean
  lines: XjdLineDto[]
}

export interface SaveXjdLineRequest {
  序号?: string
  产品编号?: string
  产品名称?: string
  产品规格?: string
  产品数量?: number
  单位?: string
  产品单价?: number
  金额?: number
  工厂询价?: number
  备注?: string
  交货时间?: string
}

export interface SaveXjdRequest {
  询价日期?: string
  客户编号?: string
  客户简称?: string
  客户名称?: string
  价格条款?: string
  币别?: string
  备注?: string
  业务员编号?: string
  业务员名称?: string
  lines: SaveXjdLineRequest[]
}

export interface PageResult<T> {
  total: number
  items: T[]
}

export const xjdApi = {
  list: (params: {
    page: number
    pageSize: number
    search?: string
    completed?: boolean
    invalid?: boolean
  }) => apiClient.get<PageResult<XjdListItem>>('/xjd', { params }).then(r => r.data),

  get: (no: string) =>
    apiClient.get<XjdDetail>(`/xjd/${no}`).then(r => r.data),

  nextNo: () =>
    apiClient.get<{ no: string }>('/xjd/next-no').then(r => r.data.no),

  create: (data: SaveXjdRequest) =>
    apiClient.post<XjdDetail>('/xjd', data).then(r => r.data),

  update: (no: string, data: SaveXjdRequest) =>
    apiClient.put<XjdDetail>(`/xjd/${no}`, data).then(r => r.data),

  delete: (no: string) =>
    apiClient.delete(`/xjd/${no}`),
}
