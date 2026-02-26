import apiClient from './client'

export interface PayreqListItem {
  申请单号: string
  日期?: string
  款项内容?: string
  收款单位?: string
  币别?: string
  金额?: number
  申请人?: string
  业务员名称?: string
  签审状态?: string
  是否已付?: boolean
  提交?: boolean
}

export interface PayreqDetail {
  申请单号: string
  日期?: string
  订单号?: string
  款项内容?: string
  币别?: string
  金额?: number
  申请事由?: string
  付款方式?: string
  报销凭证?: string
  约定付款期?: string
  收款单位?: string
  收款银行?: string
  收款账号?: string
  申请人?: string
  经办人?: string
  备注?: string
  签审状态?: string
  是否已付?: boolean
  提交?: boolean
  部门名称?: string
  业务员名称?: string
  类型?: string
  所属公司?: string
  实际付款时间?: string
}

export interface SavePayreqRequest {
  日期?: string
  订单号?: string
  款项内容?: string
  币别?: string
  金额?: number
  申请事由?: string
  付款方式?: string
  报销凭证?: string
  约定付款期?: string
  收款单位?: string
  收款银行?: string
  收款账号?: string
  申请人?: string
  经办人?: string
  备注?: string
  部门名称?: string
  业务员名称?: string
  类型?: string
  所属公司?: string
}

export interface PageResult<T> {
  total: number
  items: T[]
}

export const payreqApi = {
  list: (params: {
    page: number
    pageSize: number
    search?: string
    paid?: boolean
  }) => apiClient.get<PageResult<PayreqListItem>>('/payreq', { params }).then((r) => r.data),

  get: (no: string) =>
    apiClient.get<PayreqDetail>(`/payreq/${no}`).then((r) => r.data),

  nextNo: () =>
    apiClient.get<{ no: string }>('/payreq/next-no').then((r) => r.data.no),

  create: (data: SavePayreqRequest) =>
    apiClient.post<PayreqDetail>('/payreq', data).then((r) => r.data),

  update: (no: string, data: SavePayreqRequest) =>
    apiClient.put<PayreqDetail>(`/payreq/${no}`, data).then((r) => r.data),

  delete: (no: string) =>
    apiClient.delete(`/payreq/${no}`),
}
