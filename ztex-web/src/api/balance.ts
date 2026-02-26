import apiClient from './client'

export interface PageResult<T> {
  items: T[]
  total: number
}

export interface BalanceItem {
  年月: string
  产品编号: string
  期初匹数: number | null
  期初数量: number | null
  期初金额: number | null
  本期入库匹数: number | null
  本期入库数量: number | null
  本期入库金额: number | null
  本期出库匹数: number | null
  本期出库数量: number | null
  本期出库金额: number | null
  期末匹数: number | null
  期末数量: number | null
  期末金额: number | null
  已结账: boolean | null
}

export const balanceApi = {
  list: (params: { page?: number; pageSize?: number; search?: string; yearMonth?: string }) =>
    apiClient.get<PageResult<BalanceItem>>('/balance', { params }).then((r) => r.data),
}
