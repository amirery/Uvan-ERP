import apiClient from './client'

export interface PageResult<T> { items: T[]; total: number }

export interface FhsqdListItem {
  申请单号: string
  日期?: string
  买方简称?: string
  商品描述?: string
  合计数量?: number
  合计金额?: number
  申请人?: string
  业务员名称?: string
  签审状态?: string
  完成?: boolean
}

export interface FhsqdLineDto {
  id: number
  序号?: string
  订单号?: string
  产品编号?: string
  产品名称?: string
  产品规格?: string
  颜色?: string
  数量单位?: string
  出货数量?: number
  单价?: number
  金额?: number
  备注?: string
}

export interface FhsqdDetail {
  申请单号: string
  日期?: string
  买方简称?: string
  买方名称?: string
  商品描述?: string
  合计数量?: number
  合计金额?: number
  申请人?: string
  备注?: string
  部门名称?: string
  业务员名称?: string
  卖方简称?: string
  提交?: boolean
  签审状态?: string
  完成?: boolean
  lines: FhsqdLineDto[]
}

export interface SaveFhsqdLineRequest {
  序号?: string
  订单号?: string
  产品编号?: string
  产品名称?: string
  产品规格?: string
  颜色?: string
  数量单位?: string
  出货数量?: number
  单价?: number
  金额?: number
  备注?: string
}

export interface SaveFhsqdRequest {
  日期?: string
  买方简称?: string
  买方名称?: string
  商品描述?: string
  申请人?: string
  备注?: string
  部门名称?: string
  业务员名称?: string
  卖方简称?: string
  lines: SaveFhsqdLineRequest[]
}

export const fhsqdApi = {
  list: (p: { page: number; pageSize: number; search?: string; completed?: boolean }) =>
    apiClient.get<PageResult<FhsqdListItem>>('/fhsqd', { params: p }).then(r => r.data),

  get: (no: string) =>
    apiClient.get<FhsqdDetail>(`/fhsqd/${no}`).then(r => r.data),

  nextNo: () =>
    apiClient.get<{ no: string }>('/fhsqd/next-no').then(r => r.data.no),

  create: (req: SaveFhsqdRequest) =>
    apiClient.post<FhsqdDetail>('/fhsqd', req).then(r => r.data),

  update: (no: string, req: SaveFhsqdRequest) =>
    apiClient.put<FhsqdDetail>(`/fhsqd/${no}`, req).then(r => r.data),

  delete: (no: string) =>
    apiClient.delete(`/fhsqd/${no}`),
}
