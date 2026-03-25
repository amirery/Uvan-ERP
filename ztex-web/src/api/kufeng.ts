import apiClient from './client'

export interface PageResult<T> {
  items: T[]
  total: number
}

export interface KufengItem {
  仓库: string | null
  工厂简称: string | null
  工序: string | null
  产品编号: string | null
  产品名称: string | null
  产品规格: string | null
  门幅: string | null
  颜色: string | null
  期初匹数: number | null
  期初数量: number | null
  期初金额: number | null
  入库匹数: number | null
  入库数量: number | null
  入库金额: number | null
  出库匹数: number | null
  出库数量: number | null
  出库金额: number | null
  期末匹数: number | null
  期末数量: number | null
  期末金额: number | null
}

export const kufengApi = {
  list: (params: { page?: number; pageSize?: number; search?: string; 仓库?: string }) =>
    apiClient.get<PageResult<KufengItem>>('/kufeng', { params }).then((r) => r.data),
  warehouses: () =>
    apiClient.get<string[]>('/kufeng/warehouses').then((r) => r.data),
}
