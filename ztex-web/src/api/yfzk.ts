import apiClient from './client'

export interface PageResult<T> {
  items: T[]
  total: number
}

export interface YfzkItem {
  申请单号: string
  日期: string | null
  订单号: string | null
  收款单位: string | null
  款项内容: string | null
  币别: string | null
  金额: number | null
  约定付款期: string | null
  实际付款时间: string | null
  是否已付: boolean | null
  付款方式: string | null
  申请人: string | null
  业务员名称: string | null
  部门名称: string | null
  签审状态: string | null
}

export const yfzkApi = {
  list: (params: { page?: number; pageSize?: number; search?: string; unpaidOnly?: boolean }) =>
    apiClient.get<PageResult<YfzkItem>>('/yfzk', { params }).then(r => r.data),
}
