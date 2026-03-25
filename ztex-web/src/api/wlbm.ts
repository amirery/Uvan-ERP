import apiClient from './client'

export interface PageResult<T> {
  items: T[]
  total: number
}

export interface WlbmListItem {
  mtuuid: string
  物料编码: string | null
  物料名称: string | null
  物料类别: string | null
  物料单位: string | null
  面料名称: string | null
  克重: string | null
  门幅: string | null
  颜色: string | null
  材质: string | null
  供应商: string | null
  新建日期: string | null
}

export interface WlbmDetailDto {
  mtuuid: string
  物料编码: string | null
  物料名称: string | null
  物料类别: string | null
  单耗: number | null
  物料单位: string | null
  面料名称: string | null
  克重: string | null
  门幅: string | null
  工序: string | null
  颜色: string | null
  花型编号: string | null
  处理: string | null
  辅料大类: string | null
  产品规格: string | null
  外型尺寸: string | null
  材质: string | null
  备注: string | null
  签审状态: string | null
  新建日期: string | null
  新建人: string | null
  更新日期: string | null
  更新人: string | null
  供应商: string | null
  sku: string | null
  产品款式: string | null
}

export interface SaveWlbmRequest {
  物料编码?: string
  物料名称?: string
  物料类别?: string
  单耗?: number
  物料单位?: string
  面料名称?: string
  克重?: string
  门幅?: string
  工序?: string
  颜色?: string
  花型编号?: string
  处理?: string
  辅料大类?: string
  产品规格?: string
  外型尺寸?: string
  材质?: string
  备注?: string
  供应商?: string
  sku?: string
  产品款式?: string
}

export const wlbmApi = {
  list: (params: { page?: number; pageSize?: number; search?: string }) =>
    apiClient.get<PageResult<WlbmListItem>>('/wlbm', { params }).then(r => r.data),
  get: (id: string) =>
    apiClient.get<WlbmDetailDto>(`/wlbm/${encodeURIComponent(id)}`).then(r => r.data),
  create: (data: SaveWlbmRequest) =>
    apiClient.post<WlbmDetailDto>('/wlbm', data).then(r => r.data),
  update: (id: string, data: SaveWlbmRequest) =>
    apiClient.put<WlbmDetailDto>(`/wlbm/${encodeURIComponent(id)}`, data).then(r => r.data),
  delete: (id: string) =>
    apiClient.delete(`/wlbm/${encodeURIComponent(id)}`),
}
