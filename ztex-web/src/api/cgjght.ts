import apiClient from './client'

export interface CgjghtListItem {
  合同编号: string
  签订时间?: string
  客户简称?: string
  外销合同号?: string
  合计金额?: number
  合计数量?: number
  币别?: string
  审批ok?: boolean
  业务员名称?: string
}

export interface CgjghtLineDto {
  id: number
  序号?: string
  产品编号?: string
  产品名称?: string
  产品规格?: string
  数量?: number
  数量单位?: string
  单价?: number
  金额?: number
  外销合同号?: string
  包装方式?: string
  交货时间?: string
  备注?: string
}

export interface CgjghtDetail {
  合同编号: string
  签订时间?: string
  外销合同号?: string
  客户编号?: string
  客户简称?: string
  客户名称?: string
  签订地点?: string
  合同类型?: string
  币别?: string
  汇率?: number
  合计金额?: number
  合计数量?: number
  出货日期?: string
  付款方式?: string
  业务员编号?: string
  业务员名称?: string
  备注?: string
  审批ok?: boolean
  lines: CgjghtLineDto[]
}

export interface SaveCgjghtLineRequest {
  序号?: string
  产品编号?: string
  产品名称?: string
  产品规格?: string
  数量?: number
  数量单位?: string
  单价?: number
  金额?: number
  外销合同号?: string
  包装方式?: string
  交货时间?: string
  备注?: string
}

export interface SaveCgjghtRequest {
  签订时间?: string
  外销合同号?: string
  客户编号?: string
  客户简称?: string
  客户名称?: string
  签订地点?: string
  合同类型?: string
  币别?: string
  汇率?: number
  出货日期?: string
  付款方式?: string
  业务员编号?: string
  业务员名称?: string
  备注?: string
  lines: SaveCgjghtLineRequest[]
}

export interface PageResult<T> {
  total: number
  items: T[]
}

export const cgjghtApi = {
  list: (params: {
    page: number
    pageSize: number
    search?: string
    approved?: boolean
  }) => apiClient.get<PageResult<CgjghtListItem>>('/cgjght', { params }).then(r => r.data),

  get: (no: string) =>
    apiClient.get<CgjghtDetail>(`/cgjght/${no}`).then(r => r.data),

  nextNo: () =>
    apiClient.get<{ no: string }>('/cgjght/next-no').then(r => r.data.no),

  create: (data: SaveCgjghtRequest) =>
    apiClient.post<CgjghtDetail>('/cgjght', data).then(r => r.data),

  update: (no: string, data: SaveCgjghtRequest) =>
    apiClient.put<CgjghtDetail>(`/cgjght/${no}`, data).then(r => r.data),

  delete: (no: string) =>
    apiClient.delete(`/cgjght/${no}`),
}
