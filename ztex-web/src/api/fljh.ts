import apiClient from './client'

export interface PageResult<T> {
  items: T[]
  total: number
}

export interface FljhListItem {
  计划号: string
  订单号: string | null
  日期: string | null
  部门名称: string | null
  业务员名称: string | null
  客户订单号: string | null
  客户简称: string | null
  产品名称: string | null
  工厂交期: string | null
  操作人: string | null
  提交: boolean | null
  签审状态: string | null
  下单日期: string | null
  数量: string | null
  加工单位: string | null
}

export interface FljhLineDto {
  序号: string
  供应商: string | null
  辅料大类: string | null
  产品编号: string | null
  产品名称: string | null
  产品规格: string | null
  外型尺寸: string | null
  颜色: string | null
  克重: string | null
  预计完成时间: string | null
  实际完成时间: string | null
  件数: number | null
  下单总数量: number | null
  数量单位: string | null
  实际进仓数量: number | null
  实际出仓数量: number | null
  备注: string | null
}

export interface FljhDetail {
  计划号: string
  订单号: string | null
  日期: string | null
  部门名称: string | null
  业务员名称: string | null
  备注: string | null
  签审状态: string | null
  提交: boolean | null
  lines: FljhLineDto[]
}

export type SaveFljhLineRequest = Partial<Omit<FljhLineDto, '序号'>> & { 序号?: string }

export interface SaveFljhRequest {
  订单号?: string
  日期?: string
  部门名称?: string
  业务员名称?: string
  备注?: string
  lines: SaveFljhLineRequest[]
}

export const fljhApi = {
  list: (params: { page?: number; pageSize?: number; search?: string }) =>
    apiClient.get<PageResult<FljhListItem>>('/fljh', { params }).then((r) => r.data),
  get: (no: string) =>
    apiClient.get<FljhDetail>(`/fljh/${encodeURIComponent(no)}`).then((r) => r.data),
  nextNo: () =>
    apiClient.get<{ no: string }>('/fljh/next-no').then((r) => r.data.no),
  create: (data: SaveFljhRequest) =>
    apiClient.post<FljhDetail>('/fljh', data).then((r) => r.data),
  update: (no: string, data: SaveFljhRequest) =>
    apiClient.put<FljhDetail>(`/fljh/${encodeURIComponent(no)}`, data).then((r) => r.data),
  delete: (no: string) =>
    apiClient.delete(`/fljh/${encodeURIComponent(no)}`),
}
