import apiClient from './client'

export interface PageResult<T> {
  items: T[]
  total: number
}

export interface MldgListItem {
  合同号: string
  订单号: string | null
  日期: string | null
  供方简称: string | null
  需方简称: string | null
  部门名称: string | null
  业务员名称: string | null
  交货时间: string | null
  审核ok: boolean | null
}

export interface MldgLineDto {
  序号: string
  名称: string | null
  花型编号: string | null
  门幅: string | null
  规格: string | null
  数量: number | null
  数量单位: string | null
  单价: number | null
  要求: string | null
}

export interface MldgDetail {
  合同号: string
  订单号: string | null
  日期: string | null
  交货时间: string | null
  备注: string | null
  供方编号: string | null
  供方简称: string | null
  供方名称: string | null
  供方联系人: string | null
  需方简称: string | null
  需方联系人: string | null
  部门名称: string | null
  业务员名称: string | null
  审核ok: boolean | null
  lines: MldgLineDto[]
}

export type SaveMldgLineRequest = Partial<Omit<MldgLineDto, '序号'>> & { 序号?: string }

export interface SaveMldgRequest {
  订单号?: string
  日期?: string
  交货时间?: string
  备注?: string
  供方编号?: string
  供方简称?: string
  供方名称?: string
  供方联系人?: string
  需方简称?: string
  需方联系人?: string
  部门名称?: string
  业务员名称?: string
  lines: SaveMldgLineRequest[]
}

export const mldgApi = {
  list: (params: { page?: number; pageSize?: number; search?: string }) =>
    apiClient.get<PageResult<MldgListItem>>('/mldg', { params }).then((r) => r.data),
  get: (no: string) =>
    apiClient.get<MldgDetail>(`/mldg/${encodeURIComponent(no)}`).then((r) => r.data),
  nextNo: () =>
    apiClient.get<{ no: string }>('/mldg/next-no').then((r) => r.data.no),
  create: (data: SaveMldgRequest) =>
    apiClient.post<MldgDetail>('/mldg', data).then((r) => r.data),
  update: (no: string, data: SaveMldgRequest) =>
    apiClient.put<MldgDetail>(`/mldg/${encodeURIComponent(no)}`, data).then((r) => r.data),
  delete: (no: string) =>
    apiClient.delete(`/mldg/${encodeURIComponent(no)}`),
}
