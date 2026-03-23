import apiClient from './client'

export interface PageResult<T> {
  items: T[]
  total: number
}

export interface CpckdListItem {
  出库单号: string
  日期: string | null
  订单号: string | null
  仓库名称: string | null
  品名简述: string | null
  合计数量: number | null
  合计金额: number | null
  制单员名称: string | null
  签审状态: string | null
  完成: boolean | null
}

export interface CpckdLineDto {
  id: number
  序号: string | null
  订单号: string | null
  产品编号: string | null
  产品名称: string | null
  产品规格: string | null
  颜色: string | null
  数量: number | null
  数量单位: string | null
  箱数: number | null
  含税单价: number | null
  含税金额: number | null
  备注: string | null
}

export interface CpckdDetail {
  出库单号: string
  日期: string | null
  产品类型: string | null
  出库日期: string | null
  公司抬头: string | null
  订单号: string | null
  仓库名称: string | null
  品名简述: string | null
  部门名称: string | null
  制单员名称: string | null
  合计数量: number | null
  合计金额: number | null
  备注: string | null
  提交: boolean | null
  签审状态: string | null
  完成: boolean | null
  lines: CpckdLineDto[]
}

export interface SaveCpckdLineRequest {
  序号?: string
  订单号?: string
  产品编号?: string
  产品名称?: string
  产品规格?: string
  颜色?: string
  数量?: number
  数量单位?: string
  箱数?: number
  含税单价?: number
  含税金额?: number
  备注?: string
}

export interface SaveCpckdRequest {
  日期?: string
  产品类型?: string
  出库日期?: string
  公司抬头?: string
  订单号?: string
  仓库名称?: string
  品名简述?: string
  部门名称?: string
  制单员名称?: string
  备注?: string
  lines: SaveCpckdLineRequest[]
}

export const cpckdApi = {
  list: (params: { page?: number; pageSize?: number; search?: string; completed?: boolean }) =>
    apiClient.get<PageResult<CpckdListItem>>('/cpckd', { params }).then((r) => r.data),
  get: (no: string) =>
    apiClient.get<CpckdDetail>(`/cpckd/${encodeURIComponent(no)}`).then((r) => r.data),
  nextNo: () =>
    apiClient.get<{ no: string }>('/cpckd/next-no').then((r) => r.data.no),
  create: (data: SaveCpckdRequest) =>
    apiClient.post<CpckdDetail>('/cpckd', data).then((r) => r.data),
  update: (no: string, data: SaveCpckdRequest) =>
    apiClient.put<CpckdDetail>(`/cpckd/${encodeURIComponent(no)}`, data).then((r) => r.data),
  delete: (no: string) =>
    apiClient.delete(`/cpckd/${encodeURIComponent(no)}`),
}
