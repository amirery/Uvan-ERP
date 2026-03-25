import apiClient from './client'

export interface PageResult<T> {
  items: T[]
  total: number
}

export interface JhListItem {
  收款编号: string
  日期: string | null
  外销发票号: string | null
  外销合同号: string | null
  客户简称: string | null
  收款类型: string | null
  美金金额: number | null
  美金汇率: number | null
  结汇日期: string | null
  人民币金额: number | null
  业务员名称: string | null
  提交: boolean | null
  签审状态: string | null
}

export interface JhDetailDto {
  收款编号: string
  日期: string | null
  原始单据号: string | null
  凭证号: string | null
  订单号: string | null
  外币币别: string | null
  外销发票号: string | null
  发票金额: number | null
  外销合同号: string | null
  合同金额: number | null
  客户编号: string | null
  客户简称: string | null
  客户名称: string | null
  收款类型: string | null
  款项项目: string | null
  美金金额: number | null
  扣费: number | null
  美金汇率: number | null
  结汇日期: string | null
  人民币金额: number | null
  备注: string | null
  业务员编号: string | null
  业务员名称: string | null
  部门编号: string | null
  部门名称: string | null
  录入员: string | null
  收款人: string | null
  收款银行: string | null
  扣款收入: number | null
  补贴收入: number | null
  退税金额: number | null
  收汇差额: number | null
  锁定: boolean | null
  收款特殊说明: string | null
  提交: boolean | null
  签审状态: string | null
  完成: boolean | null
  客户扣款: number | null
}

export interface SaveJhRequest {
  日期?: string
  原始单据号?: string
  凭证号?: string
  订单号?: string
  外币币别?: string
  外销发票号?: string
  发票金额?: number
  外销合同号?: string
  合同金额?: number
  客户编号?: string
  客户简称?: string
  客户名称?: string
  收款类型?: string
  款项项目?: string
  美金金额?: number
  扣费?: number
  美金汇率?: number
  结汇日期?: string
  人民币金额?: number
  备注?: string
  业务员编号?: string
  业务员名称?: string
  部门编号?: string
  部门名称?: string
  录入员?: string
  收款人?: string
  收款银行?: string
  扣款收入?: number
  补贴收入?: number
  退税金额?: number
  收汇差额?: number
  收款特殊说明?: string
  客户扣款?: number
}

export const jhApi = {
  list: (params: { page?: number; pageSize?: number; search?: string }) =>
    apiClient.get<PageResult<JhListItem>>('/jh', { params }).then(r => r.data),
  get: (no: string) =>
    apiClient.get<JhDetailDto>(`/jh/${encodeURIComponent(no)}`).then(r => r.data),
  nextNo: () =>
    apiClient.get<{ no: string }>('/jh/next-no').then(r => r.data.no),
  create: (data: SaveJhRequest) =>
    apiClient.post<JhDetailDto>('/jh', data).then(r => r.data),
  update: (no: string, data: SaveJhRequest) =>
    apiClient.put<JhDetailDto>(`/jh/${encodeURIComponent(no)}`, data).then(r => r.data),
  delete: (no: string) =>
    apiClient.delete(`/jh/${encodeURIComponent(no)}`),
}
