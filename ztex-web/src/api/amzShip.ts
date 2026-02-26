import apiClient from './client'

export interface PageResult<T> { items: T[]; total: number }

export interface AmzShipListItem {
  shipuuid: string
  发货批次?: string
  出货日期?: string
  fnsku?: string
  sku?: string
  品名?: string
  箱数?: number
  出货数量?: number
  发货人?: string
}

export interface AmzShipDetailDto {
  shipuuid: string
  发货批次?: string
  行号?: number
  出货日期?: string
  fnsku?: string
  sku?: string
  品名?: string
  箱数?: number
  单箱数量?: number
  出货数量?: number
  发货人?: string
  出货详情?: string
  备注?: string
}

export interface SaveAmzShipRequest {
  发货批次?: string
  行号?: number
  出货日期?: string
  fnsku?: string
  sku?: string
  品名?: string
  箱数?: number
  单箱数量?: number
  出货数量?: number
  发货人?: string
  出货详情?: string
  备注?: string
}

export const amzShipApi = {
  list: (p: { page: number; pageSize: number; search?: string }) =>
    apiClient.get<PageResult<AmzShipListItem>>('/amz-ship', { params: p }).then(r => r.data),
  get: (uuid: string) =>
    apiClient.get<AmzShipDetailDto>(`/amz-ship/${uuid}`).then(r => r.data),
  create: (req: SaveAmzShipRequest) =>
    apiClient.post<{ uuid: string }>('/amz-ship', req).then(r => r.data),
  update: (uuid: string, req: SaveAmzShipRequest) =>
    apiClient.put(`/amz-ship/${uuid}`, req),
  delete: (uuid: string) =>
    apiClient.delete(`/amz-ship/${uuid}`),
}
