import apiClient from './client'

export interface PageResult<T> { items: T[]; total: number }

export interface AmzSkuListItem {
  fnsku: string
  sku?: string
  产品中文名称?: string
  尺寸?: string
  装箱数?: number
  不含税单价?: number
  asin?: string
}

export interface AmzSkuDetailDto {
  fnsku: string
  sku?: string
  产品中文名称?: string
  尺寸?: string
  面部颜色?: string
  拼接颜色?: string
  大扣颜色?: string
  装箱数?: number
  不含税单价?: number
  扣眼数量?: number
  asin?: string
  sheet名称?: string
  备注?: string
}

export interface SaveAmzSkuRequest {
  sku?: string
  产品中文名称?: string
  尺寸?: string
  面部颜色?: string
  拼接颜色?: string
  大扣颜色?: string
  装箱数?: number
  不含税单价?: number
  扣眼数量?: number
  asin?: string
  sheet名称?: string
  备注?: string
}

export interface CreateAmzSkuRequest extends SaveAmzSkuRequest {
  fnsku: string
}

export const amzSkuApi = {
  list: (p: { page: number; pageSize: number; search?: string }) =>
    apiClient.get<PageResult<AmzSkuListItem>>('/amz-sku', { params: p }).then(r => r.data),
  get: (fnsku: string) =>
    apiClient.get<AmzSkuDetailDto>(`/amz-sku/${encodeURIComponent(fnsku)}`).then(r => r.data),
  create: (req: CreateAmzSkuRequest) =>
    apiClient.post<{ fnsku: string }>('/amz-sku', req).then(r => r.data),
  update: (fnsku: string, req: SaveAmzSkuRequest) =>
    apiClient.put(`/amz-sku/${encodeURIComponent(fnsku)}`, req),
  delete: (fnsku: string) =>
    apiClient.delete(`/amz-sku/${encodeURIComponent(fnsku)}`),
}
