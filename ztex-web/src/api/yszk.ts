import apiClient from './client'

export interface PageResult<T> {
  items: T[]
  total: number
}

export interface YszkItem {
  合同号: string
  日期: string | null
  客户简称: string | null
  客户名称: string | null
  外币币别: string | null
  合计金额: number | null
  定金金额: number | null
  收款金额: number | null
  待收金额: number | null
  收款日期: string | null
  付款方式: string | null
  业务员名称: string | null
  部门名称: string | null
}

export const yszkApi = {
  list: (params: { page?: number; pageSize?: number; search?: string; hasBalance?: boolean }) =>
    apiClient.get<PageResult<YszkItem>>('/yszk', { params }).then(r => r.data),
}
