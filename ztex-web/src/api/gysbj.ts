import apiClient from './client'

export interface GysbjListItem {
  报价表号: string
  日期?: string
  品名简述?: string
  业务员名称?: string
  签审状态?: string
  完成?: boolean
  提交?: boolean
}

export interface GysbjLineDto {
  id: number
  序号: string
  询价日期?: string
  报价日期?: string
  工厂简称?: string
  工艺?: string
  产品编号?: string
  产品名称?: string
  克重?: string
  产品规格?: string
  材质?: string
  门幅?: string
  价格?: number
  业务员?: string
  备注?: string
}

export interface GysbjDetail {
  报价表号: string
  日期?: string
  品名简述?: string
  工厂列表?: string
  部门名称?: string
  业务员名称?: string
  制单员名称?: string
  签审状态?: string
  完成?: boolean
  提交?: boolean
  lines: GysbjLineDto[]
}

export interface SaveGysbjLineRequest {
  序号?: string
  询价日期?: string
  报价日期?: string
  工厂简称?: string
  工艺?: string
  产品编号?: string
  产品名称?: string
  克重?: string
  产品规格?: string
  材质?: string
  门幅?: string
  价格?: number
  业务员?: string
  备注?: string
}

export interface SaveGysbjRequest {
  日期?: string
  品名简述?: string
  工厂列表?: string
  部门名称?: string
  业务员名称?: string
  制单员名称?: string
  lines: SaveGysbjLineRequest[]
}

export interface PageResult<T> {
  total: number
  items: T[]
}

export const gysbjApi = {
  list: (params: {
    page: number
    pageSize: number
    search?: string
    completed?: boolean
  }) => apiClient.get<PageResult<GysbjListItem>>('/gysbj', { params }).then((r) => r.data),

  get: (no: string) =>
    apiClient.get<GysbjDetail>(`/gysbj/${no}`).then((r) => r.data),

  nextNo: () =>
    apiClient.get<{ no: string }>('/gysbj/next-no').then((r) => r.data.no),

  create: (data: SaveGysbjRequest) =>
    apiClient.post<GysbjDetail>('/gysbj', data).then((r) => r.data),

  update: (no: string, data: SaveGysbjRequest) =>
    apiClient.put<GysbjDetail>(`/gysbj/${no}`, data).then((r) => r.data),

  delete: (no: string) =>
    apiClient.delete(`/gysbj/${no}`),
}
