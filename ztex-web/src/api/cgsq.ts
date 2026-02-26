import apiClient from './client'

export interface CgsqListItem {
  uuid: string
  申请日期?: string
  申请部门?: string
  申请人?: string
  订单号?: string
  客户简称?: string
  业务员名称?: string
  签审状态?: string
  完成?: boolean
  提交?: boolean
}

export interface CgsqLineDto {
  id: number
  序号: string
  产品编号?: string
  产品名称?: string
  产品规格?: string
  数量?: string
  备注?: string
}

export interface CgsqDetail {
  uuid: string
  申请日期?: string
  申请部门?: string
  申请人?: string
  采购完成时间?: string
  订单号?: string
  客户简称?: string
  业务员名称?: string
  部门名称?: string
  签审状态?: string
  完成?: boolean
  提交?: boolean
  经理审核?: boolean
  lines: CgsqLineDto[]
}

export interface SaveCgsqLineRequest {
  序号?: string
  产品编号?: string
  产品名称?: string
  产品规格?: string
  数量?: string
  备注?: string
}

export interface SaveCgsqRequest {
  申请日期?: string
  申请部门?: string
  申请人?: string
  采购完成时间?: string
  订单号?: string
  客户简称?: string
  业务员名称?: string
  部门名称?: string
  lines: SaveCgsqLineRequest[]
}

export interface PageResult<T> {
  total: number
  items: T[]
}

export const cgsqApi = {
  list: (params: {
    page: number
    pageSize: number
    search?: string
    completed?: boolean
  }) => apiClient.get<PageResult<CgsqListItem>>('/cgsq', { params }).then((r) => r.data),

  get: (uuid: string) =>
    apiClient.get<CgsqDetail>(`/cgsq/${uuid}`).then((r) => r.data),

  create: (data: SaveCgsqRequest) =>
    apiClient.post<CgsqDetail>('/cgsq', data).then((r) => r.data),

  update: (uuid: string, data: SaveCgsqRequest) =>
    apiClient.put<CgsqDetail>(`/cgsq/${uuid}`, data).then((r) => r.data),

  delete: (uuid: string) =>
    apiClient.delete(`/cgsq/${uuid}`),
}
