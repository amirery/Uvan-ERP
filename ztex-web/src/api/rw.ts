import apiClient from './client'

export interface RwItem {
  id: number
  生产传递单号: string
  订单号: string | null
  生产工厂: string | null
  生产工序: string | null
  日期: string | null
  产品编号: string
  中文名称: string | null
  产品规格: string | null
  产品款式: string | null
  花型中文名称: string | null
  颜色: string | null
  数量: number | null
  生产数量: number | null
  数量单位: string | null
  条码数: number | null
  打印数: number | null
  下单人: string | null
  工厂交货日期: string | null
  已扫码工序: string | null
}

export const rwApi = {
  list: (params: { search?: string; page?: number; pageSize?: number }) =>
    apiClient.get<{ items: RwItem[]; total: number }>('/rw', { params }).then(r => r.data),
}
