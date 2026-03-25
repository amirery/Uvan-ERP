import apiClient from './client'

export interface PageResult<T> {
  items: T[]
  total: number
}

export interface CbhzItem {
  订单号: string | null
  订单总成本: number | null
  面料成本: number | null
  辅料成本: number | null
  成品加工成本: number | null
  运费金额: number | null
  费用金额: number | null
}

export const cbhzApi = {
  list: (params: { page?: number; pageSize?: number; search?: string }) =>
    apiClient.get<PageResult<CbhzItem>>('/cbhz', { params }).then(r => r.data),
}
