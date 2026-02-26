import apiClient from './client'

export interface PageResult<T> { items: T[]; total: number }

export interface FhdListItem {
  id: number
  发货单号?: string
  日期?: string
  客户简称?: string
  出货箱数?: number
  出货日期?: string
  业务员?: string
  部门名称?: string
  签审状态?: string
}

export interface FhdLineDto {
  序号: string
  订单号?: string
  产品条码?: string
  花型中文名称?: string
  产品规格?: string
  装箱数量?: number
  箱号?: string
  箱数?: number
  数量?: number
  单价?: number
  金额?: number
  备注?: string
}

export interface FhdDetailDto extends FhdListItem {
  客户名称?: string
  收货地址?: string
  品牌?: string
  商品描述?: string
  制单员名称?: string
  备注?: string
  lines: FhdLineDto[]
}

export interface SaveFhdLineRequest {
  序号?: string
  订单号?: string
  产品条码?: string
  花型中文名称?: string
  产品规格?: string
  装箱数量?: number
  箱号?: string
  箱数?: number
  数量?: number
  单价?: number
  金额?: number
  备注?: string
}

export interface SaveFhdRequest {
  日期?: string
  客户简称?: string
  客户名称?: string
  收货地址?: string
  品牌?: string
  业务员?: string
  出货箱数?: number
  出货日期?: string
  商品描述?: string
  部门名称?: string
  制单员名称?: string
  备注?: string
  lines: SaveFhdLineRequest[]
}

export const fhdApi = {
  list: (p: { page: number; pageSize: number; search?: string }) =>
    apiClient.get<PageResult<FhdListItem>>('/fhd', { params: p }).then(r => r.data),
  get: (id: number) =>
    apiClient.get<FhdDetailDto>(`/fhd/${id}`).then(r => r.data),
  nextNo: () => apiClient.get<string>('/fhd/next-no').then(r => r.data),
  create: (req: SaveFhdRequest) =>
    apiClient.post<{ id: number }>('/fhd', req).then(r => r.data),
  update: (id: number, req: SaveFhdRequest) =>
    apiClient.put(`/fhd/${id}`, req),
  delete: (id: number) =>
    apiClient.delete(`/fhd/${id}`),
}
