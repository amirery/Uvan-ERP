import apiClient from './client'

export interface PageResult<T> { items: T[]; total: number }

export interface FhjhListItem {
  计划号: string
  日期?: string | null
  买方简称?: string | null
  商品描述?: string | null
  合计数量?: number | null
  合计金额?: number | null
  业务员?: string | null
  签审状态?: string | null
  完成?: boolean | null
}

export interface FhjhLineDto {
  id: number
  序号?: string | null
  订单号?: string | null
  产品编号?: string | null
  产品名称?: string | null
  产品规格?: string | null
  颜色?: string | null
  数量单位?: string | null
  数量?: number | null
  单价?: number | null
  金额?: number | null
  箱数?: number | null
  备注?: string | null
}

export interface FhjhDetail {
  计划号: string
  日期?: string | null
  销售类型?: string | null
  发票号?: string | null
  发货日期?: string | null
  订单号?: string | null
  所属公司?: string | null
  买方简称?: string | null
  买方名称?: string | null
  商品描述?: string | null
  合计数量?: number | null
  币别?: string | null
  合计金额?: number | null
  业务员?: string | null
  制单员名称?: string | null
  提交?: boolean | null
  签审状态?: string | null
  完成?: boolean | null
  备注?: string | null
  lines: FhjhLineDto[]
}

export interface SaveFhjhLineRequest {
  序号?: string
  订单号?: string
  产品编号?: string
  产品名称?: string
  产品规格?: string
  颜色?: string
  数量单位?: string
  数量?: number
  单价?: number
  金额?: number
  箱数?: number
  备注?: string
}

export interface SaveFhjhRequest {
  日期?: string
  销售类型?: string
  发票号?: string
  发货日期?: string
  订单号?: string
  所属公司?: string
  买方简称?: string
  买方名称?: string
  商品描述?: string
  币别?: string
  业务员?: string
  制单员名称?: string
  备注?: string
  lines: SaveFhjhLineRequest[]
}

export const fhjhApi = {
  list: (p: { page: number; pageSize: number; search?: string; completed?: boolean }) =>
    apiClient.get<PageResult<FhjhListItem>>('/fhjh', { params: p }).then(r => r.data),

  get: (no: string) =>
    apiClient.get<FhjhDetail>(`/fhjh/${encodeURIComponent(no)}`).then(r => r.data),

  nextNo: () =>
    apiClient.get<{ no: string }>('/fhjh/next-no').then(r => r.data.no),

  create: (req: SaveFhjhRequest) =>
    apiClient.post<FhjhDetail>('/fhjh', req).then(r => r.data),

  update: (no: string, req: SaveFhjhRequest) =>
    apiClient.put<FhjhDetail>(`/fhjh/${encodeURIComponent(no)}`, req).then(r => r.data),

  delete: (no: string) =>
    apiClient.delete(`/fhjh/${encodeURIComponent(no)}`),
}
