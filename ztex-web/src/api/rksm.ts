import apiClient from './client'

export interface RksmItem {
  id: number
  流转码: string | null
  日期: string | null
  订单号: string | null
  花型中文名称: string | null
  颜色: string | null
  产品规格: string | null
  装箱数量: number | null
  箱数: number | null
  合计数量: number | null
  扫码人: string | null
  码类型: string | null
  批次号: string | null
  成品入库单号: string | null
  产品编号: string | null
}

export const rksmApi = {
  list: (params: { search?: string; orderNo?: string; page?: number; pageSize?: number }) =>
    apiClient.get<{ items: RksmItem[]; total: number }>('/rksm', { params }).then(r => r.data),
}
