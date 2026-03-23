import apiClient from './client'

export interface KhgzListItem {
  Uuid: string
  日期?: string
  客户简称?: string
  联系人?: string
  成交状态?: string
  开发人?: string
  市场?: string
  采购产品?: string
  业务员名称?: string
  签审状态?: string
  完成?: boolean
}

export interface KhgzDetail {
  Uuid: string
  日期?: string
  客户简称?: string
  客户名称?: string
  客户等级?: string
  来源?: string
  联系人?: string
  邮箱?: string
  联系方式?: string
  公司网站?: string
  市场?: string
  地址?: string
  成交状态?: string
  采购产品?: string
  成交订单?: string
  成交时间?: string
  成交金额?: string
  备注?: string
  已转客户表?: boolean
  开发人?: string
  部门名称?: string
  业务员名称?: string
  客户国别?: string
  下单累计金额?: string
  下单周期?: string
  跟进情况?: string
  签审状态?: string
  完成?: boolean
}

export interface SaveKhgzRequest {
  日期?: string
  客户简称?: string
  客户名称?: string
  客户等级?: string
  来源?: string
  联系人?: string
  邮箱?: string
  联系方式?: string
  公司网站?: string
  市场?: string
  地址?: string
  成交状态?: string
  采购产品?: string
  成交订单?: string
  成交时间?: string
  成交金额?: string
  备注?: string
  开发人?: string
  部门名称?: string
  业务员名称?: string
  客户国别?: string
  下单周期?: string
  跟进情况?: string
}

export interface PageResult<T> {
  total: number
  items: T[]
}

export const khgzApi = {
  list: (params: {
    page: number
    pageSize: number
    search?: string
    completed?: boolean
  }) => apiClient.get<PageResult<KhgzListItem>>('/khgz', { params }).then(r => r.data),

  get: (uuid: string) =>
    apiClient.get<KhgzDetail>(`/khgz/${uuid}`).then(r => r.data),

  create: (data: SaveKhgzRequest) =>
    apiClient.post<KhgzDetail>('/khgz', data).then(r => r.data),

  update: (uuid: string, data: SaveKhgzRequest) =>
    apiClient.put<KhgzDetail>(`/khgz/${uuid}`, data).then(r => r.data),

  delete: (uuid: string) =>
    apiClient.delete(`/khgz/${uuid}`),
}
