import apiClient from './client'

export interface PageResult<T> { items: T[]; total: number }

export interface AmzOrderListItem {
  id: number
  订单号?: string
  序号?: string
  日期?: string
  花型中文名称?: string
  数量?: number
  sku?: string
  签审状态?: string
  业务员名称?: string
}

export interface AmzOrderDetailDto {
  id: number
  订单号?: string
  序号?: string
  日期?: string
  条形码?: string
  花型中文名称?: string
  颜色?: string
  规格?: string
  数量?: number
  单位?: string
  装箱数量?: number
  箱数?: number
  sku?: string
  装箱明细?: string
  备注?: string
  部门名称?: string
  业务员名称?: string
  签审状态?: string
}

export interface SaveAmzOrderRequest {
  订单号?: string
  序号?: string
  日期?: string
  条形码?: string
  花型中文名称?: string
  颜色?: string
  规格?: string
  数量?: number
  单位?: string
  装箱数量?: number
  箱数?: number
  sku?: string
  装箱明细?: string
  备注?: string
  部门名称?: string
  业务员名称?: string
}

export const amzOrderApi = {
  list: (p: { page: number; pageSize: number; search?: string }) =>
    apiClient.get<PageResult<AmzOrderListItem>>('/amz-orders', { params: p }).then(r => r.data),
  get: (id: number) =>
    apiClient.get<AmzOrderDetailDto>(`/amz-orders/${id}`).then(r => r.data),
  create: (req: SaveAmzOrderRequest) =>
    apiClient.post<{ id: number }>('/amz-orders', req).then(r => r.data),
  update: (id: number, req: SaveAmzOrderRequest) =>
    apiClient.put(`/amz-orders/${id}`, req),
  delete: (id: number) =>
    apiClient.delete(`/amz-orders/${id}`),
}
