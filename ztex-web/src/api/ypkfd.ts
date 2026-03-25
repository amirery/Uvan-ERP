import apiClient from './client'

export interface PageResult<T> {
  items: T[]
  total: number
}

export interface YpkfdListItem {
  开发单号: string
  日期: string | null
  打样类型: string | null
  品名简述: string | null
  部门名称: string | null
  业务员名称: string | null
  制单员名称: string | null
  提交: boolean | null
  完成: boolean | null
  签审状态: string | null
}

export interface YpkfdLineDto {
  序号: string
  业务员: string | null
  产品编号: string | null
  产品名称: string | null
  产品规格: string | null
  材质: string | null
  门幅: string | null
  工艺: string | null
  要求完成时间: string | null
  样品类型: string | null
  订单号: string | null
  定单号: string | null
  坯布价格: number | null
  客户简称: string | null
  起订量: string | null
  工厂简称: string | null
  目标开发完成时间: string | null
  样品需要米数: string | null
  打样制版费: string | null
  备注: string | null
}

export interface YpkfdDetailDto {
  开发单号: string
  日期: string | null
  品名简述: string | null
  打样类型: string | null
  工厂列表: string | null
  部门名称: string | null
  业务员名称: string | null
  制单员名称: string | null
  完成: boolean | null
  提交: boolean | null
  签审状态: string | null
  lines: YpkfdLineDto[]
}

export interface SaveYpkfdLineRequest {
  序号?: string
  业务员?: string
  产品编号?: string
  产品名称?: string
  产品规格?: string
  材质?: string
  门幅?: string
  工艺?: string
  要求完成时间?: string
  样品类型?: string
  订单号?: string
  定单号?: string
  坯布价格?: number
  客户简称?: string
  起订量?: string
  工厂简称?: string
  目标开发完成时间?: string
  样品需要米数?: string
  打样制版费?: string
  备注?: string
}

export interface SaveYpkfdRequest {
  日期?: string
  品名简述?: string
  打样类型?: string
  工厂列表?: string
  部门名称?: string
  业务员名称?: string
  制单员名称?: string
  lines: SaveYpkfdLineRequest[]
}

export const ypkfdApi = {
  list: (params: { page?: number; pageSize?: number; search?: string }) =>
    apiClient.get<PageResult<YpkfdListItem>>('/ypkfd', { params }).then(r => r.data),
  get: (no: string) =>
    apiClient.get<YpkfdDetailDto>(`/ypkfd/${encodeURIComponent(no)}`).then(r => r.data),
  nextNo: () =>
    apiClient.get<{ no: string }>('/ypkfd/next-no').then(r => r.data.no),
  create: (data: SaveYpkfdRequest) =>
    apiClient.post<YpkfdDetailDto>('/ypkfd', data).then(r => r.data),
  update: (no: string, data: SaveYpkfdRequest) =>
    apiClient.put<YpkfdDetailDto>(`/ypkfd/${encodeURIComponent(no)}`, data).then(r => r.data),
  delete: (no: string) =>
    apiClient.delete(`/ypkfd/${encodeURIComponent(no)}`),
}
