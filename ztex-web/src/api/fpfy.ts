import apiClient from './client'

export interface PageResult<T> {
  items: T[]
  total: number
}

export interface FpfyListItem {
  发票号: string
  发票日期: string | null
  订单号: string | null
  客户简称: string | null
  货代名称: string | null
  部门名称: string | null
  业务员名称: string | null
  费用总金额: number | null
  输入状态: string | null
}

export interface FpfyLineDto {
  id: number
  序号: string
  订单号: string | null
  货代名称: string | null
  日期: string | null
  费用名称: string | null
  花型颜色: string | null
  套色: number | null
  套色单价: number | null
  金额: number | null
  备注: string | null
  无税金额: number | null
  税率: number | null
  部门名称: string | null
  业务员名称: string | null
  完成: boolean | null
}

export interface FpfyDetailDto {
  发票号: string
  lines: FpfyLineDto[]
}

export interface SaveFpfyLineRequest {
  序号?: string
  订单号?: string
  货代名称?: string
  日期?: string
  费用名称?: string
  花型颜色?: string
  套色?: number
  套色单价?: number
  金额?: number
  备注?: string
  无税金额?: number
  税率?: number
  部门名称?: string
  业务员名称?: string
}

export interface SaveFpfyRequest {
  lines: SaveFpfyLineRequest[]
}

export const fpfyApi = {
  list: (params: { page?: number; pageSize?: number; search?: string }) =>
    apiClient.get<PageResult<FpfyListItem>>('/fpfy', { params }).then(r => r.data),
  get: (no: string) =>
    apiClient.get<FpfyDetailDto>(`/fpfy/${encodeURIComponent(no)}`).then(r => r.data),
  save: (no: string, data: SaveFpfyRequest) =>
    apiClient.put<FpfyDetailDto>(`/fpfy/${encodeURIComponent(no)}`, data).then(r => r.data),
  delete: (no: string) =>
    apiClient.delete(`/fpfy/${encodeURIComponent(no)}`),
}
