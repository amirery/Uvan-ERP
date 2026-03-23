import apiClient from './client'

export interface PageResult<T> { items: T[]; total: number }

export interface BankhzbListItem {
  对账单号: string
  制单日期?: string
  年月?: string
  公司?: string
  收入总金额?: number
  支出总金额?: number
  审核ok?: boolean
  业务员名称?: string
}

export interface BankhzbLineDto {
  id: number
  序号?: string
  日期?: string
  凭证编号?: string
  事项摘要?: string
  收入?: number
  支出?: number
  余额?: number
}

export interface BankhzbDetailDto extends BankhzbListItem {
  锁定?: boolean
  部门名称?: string
  lines: BankhzbLineDto[]
}

export interface SaveBankhzbLineRequest {
  序号?: string
  日期?: string
  凭证编号?: string
  事项摘要?: string
  收入?: number
  支出?: number
  余额?: number
}

export interface SaveBankhzbRequest {
  制单日期?: string
  年月?: string
  公司?: string
  部门名称?: string
  业务员名称?: string
  lines: SaveBankhzbLineRequest[]
}

export const bankhzbApi = {
  list: (p: { page: number; pageSize: number; search?: string }) =>
    apiClient.get<PageResult<BankhzbListItem>>('/bankhzb', { params: p }).then(r => r.data),
  get: (no: string) =>
    apiClient.get<BankhzbDetailDto>(`/bankhzb/${encodeURIComponent(no)}`).then(r => r.data),
  create: (req: SaveBankhzbRequest) =>
    apiClient.post<BankhzbDetailDto>('/bankhzb', req).then(r => r.data),
  update: (no: string, req: SaveBankhzbRequest) =>
    apiClient.put<BankhzbDetailDto>(`/bankhzb/${encodeURIComponent(no)}`, req).then(r => r.data),
  delete: (no: string) =>
    apiClient.delete(`/bankhzb/${encodeURIComponent(no)}`),
}
