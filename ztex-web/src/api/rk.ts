import apiClient from './client'

export interface PageResult<T> {
  items: T[]
  total: number
}

export interface RkListItem {
  入库单号: string
  日期: string | null
  仓库: string | null
  仓库名称: string | null
  产品类型: string | null
  工厂简称: string | null
  订单号: string | null
  业务员名称: string | null
  审核ok: boolean | null
  签审状态: string | null
  完成: boolean | null
}

export interface RkLineDto {
  序号: string
  产品编号: string | null
  产品名称: string | null
  产品规格: string | null
  颜色: string | null
  数量: number | null
  次品数量: number | null
  数量单位: string | null
  匹数: number | null
  箱数: number | null
  码尺: number | null
  含税单价: number | null
  含税金额: number | null
  工厂简称: string | null
  订单号: string | null
  工序: string | null
  备注: string | null
}

export interface RkDetail {
  入库单号: string
  日期: string | null
  仓库: string | null
  仓库名称: string | null
  产品类型: string | null
  工厂简称: string | null
  订单号: string | null
  送货日期: string | null
  品名简述: string | null
  业务员名称: string | null
  部门名称: string | null
  审核ok: boolean | null
  签审状态: string | null
  完成: boolean | null
  lines: RkLineDto[]
}

export type SaveRkLineRequest = Partial<Omit<RkLineDto, '序号'>> & { 序号?: string }

export interface SaveRkRequest {
  日期?: string
  仓库?: string
  仓库名称?: string
  产品类型?: string
  工厂简称?: string
  订单号?: string
  送货日期?: string
  品名简述?: string
  业务员名称?: string
  部门名称?: string
  lines: SaveRkLineRequest[]
}

export const rkApi = {
  list: (params: { page?: number; pageSize?: number; search?: string }) =>
    apiClient.get<PageResult<RkListItem>>('/rk', { params }).then((r) => r.data),
  get: (no: string) =>
    apiClient.get<RkDetail>(`/rk/${encodeURIComponent(no)}`).then((r) => r.data),
  nextNo: () =>
    apiClient.get<{ no: string }>('/rk/next-no').then((r) => r.data.no),
  create: (data: SaveRkRequest) =>
    apiClient.post<RkDetail>('/rk', data).then((r) => r.data),
  update: (no: string, data: SaveRkRequest) =>
    apiClient.put<RkDetail>(`/rk/${encodeURIComponent(no)}`, data).then((r) => r.data),
  delete: (no: string) =>
    apiClient.delete(`/rk/${encodeURIComponent(no)}`),
}
