import apiClient from './client'

export interface PageResult<T> { items: T[]; total: number }

export interface WfjgdListItem {
  加工单号: string
  交货日期?: string | null
  订单号?: string | null
  加工单位简称?: string | null
  外发负责人?: string | null
  业务员名称?: string | null
  签审状态?: string | null
  完成?: boolean | null
}

export interface WfjgdLineDto {
  id: number
  序号?: string | null
  产品编号?: string | null
  产品名称?: string | null
  产品规格?: string | null
  数量?: number | null
  加工单价?: number | null
  计量单位?: string | null
  加工内容?: string | null
  备注?: string | null
}

export interface WfjgdDetail {
  加工单号: string
  交货日期?: string | null
  领货日期?: string | null
  订单号?: string | null
  加工单位编号?: string | null
  加工单位简称?: string | null
  加工单位?: string | null
  外发负责人?: string | null
  备注?: string | null
  部门名称?: string | null
  业务员名称?: string | null
  提交?: boolean | null
  签审状态?: string | null
  完成?: boolean | null
  lines: WfjgdLineDto[]
}

export interface SaveWfjgdLineRequest {
  序号?: string
  产品编号?: string
  产品名称?: string
  产品规格?: string
  数量?: number
  加工单价?: number
  计量单位?: string
  加工内容?: string
  做工要求?: string
  备注?: string
}

export interface SaveWfjgdRequest {
  交货日期?: string
  领货日期?: string
  订单号?: string
  加工单位编号?: string
  加工单位简称?: string
  加工单位?: string
  外发负责人?: string
  备注?: string
  部门名称?: string
  业务员名称?: string
  lines: SaveWfjgdLineRequest[]
}

export const wfjgdApi = {
  list: (p: { page: number; pageSize: number; search?: string; completed?: boolean }) =>
    apiClient.get<PageResult<WfjgdListItem>>('/wfjgd', { params: p }).then(r => r.data),

  get: (no: string) =>
    apiClient.get<WfjgdDetail>(`/wfjgd/${encodeURIComponent(no)}`).then(r => r.data),

  nextNo: () =>
    apiClient.get<{ no: string }>('/wfjgd/next-no').then(r => r.data.no),

  create: (req: SaveWfjgdRequest) =>
    apiClient.post<WfjgdDetail>('/wfjgd', req).then(r => r.data),

  update: (no: string, req: SaveWfjgdRequest) =>
    apiClient.put<WfjgdDetail>(`/wfjgd/${encodeURIComponent(no)}`, req).then(r => r.data),

  delete: (no: string) =>
    apiClient.delete(`/wfjgd/${encodeURIComponent(no)}`),
}
