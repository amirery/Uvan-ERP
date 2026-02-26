import apiClient from './client'

export interface PageResult<T> { items: T[]; total: number }

export interface BankListItem {
  对账单号: string
  制单日期?: string
  年月?: string
  公司?: string
  收入总金额?: number
  支出总金额?: number
  审核ok?: boolean
  部门名称?: string
  业务员名称?: string
}

export interface BankLineDto {
  序号: string
  日期?: string
  凭证编号?: string
  事项摘要?: string
  收入?: number
  支出?: number
  余额?: number
}

export interface BankDetailDto extends BankListItem {
  lines: BankLineDto[]
}

export interface SaveBankLineRequest {
  序号?: string
  日期?: string
  凭证编号?: string
  事项摘要?: string
  收入?: number
  支出?: number
  余额?: number
}

export interface SaveBankRequest {
  制单日期?: string
  年月?: string
  公司?: string
  部门名称?: string
  业务员名称?: string
  lines: SaveBankLineRequest[]
}

export const bankApi = {
  list: (p: { page: number; pageSize: number; search?: string }) =>
    apiClient.get<PageResult<BankListItem>>('/bank', { params: p }).then(r => r.data),
  get: (no: string) =>
    apiClient.get<BankDetailDto>(`/bank/${encodeURIComponent(no)}`).then(r => r.data),
  nextNo: () => apiClient.get<string>('/bank/next-no').then(r => r.data),
  create: (req: SaveBankRequest) =>
    apiClient.post<{ no: string }>('/bank', req).then(r => r.data),
  update: (no: string, req: SaveBankRequest) =>
    apiClient.put(`/bank/${encodeURIComponent(no)}`, req),
  delete: (no: string) =>
    apiClient.delete(`/bank/${encodeURIComponent(no)}`),
}
