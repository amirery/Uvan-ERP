import apiClient from './client'

export interface PageResult<T> {
  items: T[]
  total: number
}

export interface WgdListItem {
  完工单号: string
  日期: string | null
  业务员名称: string | null
  部门名称: string | null
  审批ok: boolean | null
  完成: boolean | null
}

export interface WgdLineDto {
  序号: string
  工序: string | null
  订单号: string | null
  产品名称: string | null
  产品规格: string | null
  花型中文名称: string | null
  完工部门: string | null
  完工人员: string | null
  完工数量: number | null
  数量单位: string | null
  工价: number | null
  金额: number | null
  备注: string | null
}

export interface WgdDetail {
  完工单号: string
  日期: string | null
  业务员名称: string | null
  部门名称: string | null
  审批ok: boolean | null
  完成: boolean | null
  lines: WgdLineDto[]
}

export type SaveWgdLineRequest = Partial<Omit<WgdLineDto, '序号'>> & { 序号?: string }

export interface SaveWgdRequest {
  日期?: string
  业务员名称?: string
  部门名称?: string
  lines: SaveWgdLineRequest[]
}

export const wgdApi = {
  list: (params: { page?: number; pageSize?: number; search?: string }) =>
    apiClient.get<PageResult<WgdListItem>>('/wgd', { params }).then((r) => r.data),
  get: (no: string) =>
    apiClient.get<WgdDetail>(`/wgd/${encodeURIComponent(no)}`).then((r) => r.data),
  nextNo: () =>
    apiClient.get<{ no: string }>('/wgd/next-no').then((r) => r.data.no),
  create: (data: SaveWgdRequest) =>
    apiClient.post<WgdDetail>('/wgd', data).then((r) => r.data),
  update: (no: string, data: SaveWgdRequest) =>
    apiClient.put<WgdDetail>(`/wgd/${encodeURIComponent(no)}`, data).then((r) => r.data),
  delete: (no: string) =>
    apiClient.delete(`/wgd/${encodeURIComponent(no)}`),
}
