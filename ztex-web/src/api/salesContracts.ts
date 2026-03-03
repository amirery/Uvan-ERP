import apiClient from './client'

export interface ContractListItem {
  合同号: string
  日期?: string
  客户简称?: string
  客户名称?: string
  外币币别?: string
  合计金额?: number
  合计数量?: number
  业务员名称?: string
  审批ok?: boolean
  完成?: boolean
  签审状态?: string
  客户订单号?: string
}

export interface ContractLineDto {
  id: number
  序号?: string
  产品编号?: string
  产品名称?: string
  产品规格?: string
  颜色?: string
  产品数量?: number
  数量单位?: string
  产品单价?: number
  总金额?: number
  收购单价?: number
  收购金额?: number
  箱数?: number
  包装方式?: string
  备注?: string
  交货时间?: string
}

export interface ContractDetail {
  合同号: string
  日期?: string
  客户编号?: string
  客户简称?: string
  客户名称?: string
  客户订单号?: string
  外币币别?: string
  贸易方式?: string
  价格条款?: string
  付款方式?: string
  付款说明?: string
  装船时间?: string
  运输方式?: string
  起运港口?: string
  目的港口?: string
  备货天数?: number
  业务员编号?: string
  业务员名称?: string
  备注?: string
  品名简述?: string
  合计金额?: number
  合计数量?: number
  合计件数?: number
  总箱数?: number
  完成?: boolean
  审批ok?: boolean
  签审状态?: string
  提交?: boolean
  lines: ContractLineDto[]
}

export interface SaveContractLineRequest {
  序号?: string
  产品编号?: string
  产品名称?: string
  产品规格?: string
  颜色?: string
  产品数量?: number
  数量单位?: string
  产品单价?: number
  总金额?: number
  收购单价?: number
  收购金额?: number
  箱数?: number
  包装方式?: string
  备注?: string
  交货时间?: string
}

export interface SaveContractRequest {
  日期?: string
  客户编号?: string
  客户简称?: string
  客户名称?: string
  客户订单号?: string
  外币币别?: string
  贸易方式?: string
  价格条款?: string
  付款方式?: string
  付款说明?: string
  装船时间?: string
  运输方式?: string
  起运港口?: string
  目的港口?: string
  备货天数?: number
  业务员编号?: string
  业务员名称?: string
  备注?: string
  品名简述?: string
  lines: SaveContractLineRequest[]
}

export interface PageResult<T> {
  total: number
  items: T[]
}

export const wxhtApi = {
  list: (params: {
    page: number
    pageSize: number
    search?: string
    completed?: boolean
    approved?: boolean
    sortField?: string
    sortOrder?: 'asc' | 'desc'
  }) => apiClient.get<PageResult<ContractListItem>>('/wxht', { params }).then(r => r.data),

  get: (no: string) =>
    apiClient.get<ContractDetail>(`/wxht/${no}`).then(r => r.data),

  nextNo: () =>
    apiClient.get<{ no: string }>('/wxht/next-no').then(r => r.data.no),

  create: (data: SaveContractRequest) =>
    apiClient.post<ContractDetail>('/wxht', data).then(r => r.data),

  update: (no: string, data: SaveContractRequest) =>
    apiClient.put<ContractDetail>(`/wxht/${no}`, data).then(r => r.data),

  delete: (no: string) =>
    apiClient.delete(`/wxht/${no}`),
}
