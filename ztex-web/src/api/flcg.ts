import apiClient from './client'

export interface PageResult<T> {
  items: T[]
  total: number
}

export interface FlcgListItem {
  采购编号: string
  订单号: string | null
  日期: string | null
  工厂简称: string | null
  部门名称: string | null
  业务员名称: string | null
  交货日期: string | null
  审核ok: boolean | null
}

export interface FlcgLineDto {
  序号: string
  产品编号: string | null
  产品名称: string | null
  产品规格: string | null
  数量: number | null
  数量单位: string | null
  单价: number | null
  总金额: number | null
  质量要求: string | null
}

export interface FlcgDetail {
  采购编号: string
  订单号: string | null
  日期: string | null
  交货日期: string | null
  送货地点: string | null
  工厂编号: string | null
  工厂简称: string | null
  生产单位: string | null
  联系人: string | null
  联系电话: string | null
  下单人: string | null
  审核人: string | null
  部门名称: string | null
  业务员名称: string | null
  本公司抬头: string | null
  备注: string | null
  审核ok: boolean | null
  lines: FlcgLineDto[]
}

export type SaveFlcgLineRequest = Partial<Omit<FlcgLineDto, '序号'>> & { 序号?: string }

export interface SaveFlcgRequest {
  订单号?: string
  日期?: string
  交货日期?: string
  送货地点?: string
  工厂编号?: string
  工厂简称?: string
  生产单位?: string
  联系人?: string
  联系电话?: string
  下单人?: string
  审核人?: string
  部门名称?: string
  业务员名称?: string
  本公司抬头?: string
  备注?: string
  lines: SaveFlcgLineRequest[]
}

export const flcgApi = {
  list: (params: { page?: number; pageSize?: number; search?: string }) =>
    apiClient.get<PageResult<FlcgListItem>>('/flcg', { params }).then((r) => r.data),
  get: (no: string) =>
    apiClient.get<FlcgDetail>(`/flcg/${encodeURIComponent(no)}`).then((r) => r.data),
  nextNo: () =>
    apiClient.get<{ no: string }>('/flcg/next-no').then((r) => r.data.no),
  create: (data: SaveFlcgRequest) =>
    apiClient.post<FlcgDetail>('/flcg', data).then((r) => r.data),
  update: (no: string, data: SaveFlcgRequest) =>
    apiClient.put<FlcgDetail>(`/flcg/${encodeURIComponent(no)}`, data).then((r) => r.data),
  delete: (no: string) =>
    apiClient.delete(`/flcg/${encodeURIComponent(no)}`),
}
