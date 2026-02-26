import apiClient from './client'

export interface XshtListItem {
  合同号: string
  日期?: string
  买方简称?: string
  卖方简称?: string
  合计金额?: number
  合计数量?: number
  完成?: boolean
  业务员名称?: string
  签审状态?: string
}

export interface XshtLineDto {
  id: number
  序号?: string
  产品编号?: string
  产品名称?: string
  产品规格?: string
  颜色?: string
  数量?: number
  数量单位?: string
  单价?: number
  金额?: number
  箱数?: number
  备注?: string
}

export interface XshtDetail {
  合同号: string
  日期?: string
  合同类型?: string
  买方简称?: string
  买方名称?: string
  买方地址?: string
  买方电话?: string
  买方代表?: string
  卖方简称?: string
  卖方代表?: string
  交货日期?: string
  签订地址?: string
  商品描述?: string
  合计金额?: number
  合计数量?: number
  合同条款?: string
  备注?: string
  业务员编号?: string
  业务员名称?: string
  完成?: boolean
  签审状态?: string
  lines: XshtLineDto[]
}

export interface SaveXshtLineRequest {
  序号?: string
  产品编号?: string
  产品名称?: string
  产品规格?: string
  颜色?: string
  数量?: number
  数量单位?: string
  单价?: number
  金额?: number
  箱数?: number
  备注?: string
}

export interface SaveXshtRequest {
  日期?: string
  合同类型?: string
  买方简称?: string
  买方名称?: string
  买方地址?: string
  买方电话?: string
  买方代表?: string
  卖方简称?: string
  卖方代表?: string
  交货日期?: string
  签订地址?: string
  商品描述?: string
  合同条款?: string
  备注?: string
  业务员编号?: string
  业务员名称?: string
  lines: SaveXshtLineRequest[]
}

export interface PageResult<T> {
  total: number
  items: T[]
}

export const xshtApi = {
  list: (params: {
    page: number
    pageSize: number
    search?: string
    completed?: boolean
  }) => apiClient.get<PageResult<XshtListItem>>('/xsht', { params }).then(r => r.data),

  get: (no: string) =>
    apiClient.get<XshtDetail>(`/xsht/${no}`).then(r => r.data),

  nextNo: () =>
    apiClient.get<{ no: string }>('/xsht/next-no').then(r => r.data.no),

  create: (data: SaveXshtRequest) =>
    apiClient.post<XshtDetail>('/xsht', data).then(r => r.data),

  update: (no: string, data: SaveXshtRequest) =>
    apiClient.put<XshtDetail>(`/xsht/${no}`, data).then(r => r.data),

  delete: (no: string) =>
    apiClient.delete(`/xsht/${no}`),
}
