import apiClient from './client'

export interface PageResult<T> {
  items: T[]
  total: number
}

export interface MljhListItem {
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
  完成: boolean | null
}

export interface MljhLineDto {
  序号: string
  工序: string | null
  工厂简称: string | null
  产品编号: string | null
  产品名称: string | null
  产品规格: string | null
  克重: string | null
  门幅: string | null
  颜色: string | null
  预计完成时间: string | null
  实际完成时间: string | null
  计划用量: number | null
  数量单位: string | null
  坯布需用量: number | null
  坯布实发: number | null
  产品数量: number | null
  进仓数: number | null
  出仓数: number | null
  备注: string | null
}

export interface MljhDetail {
  计划号: string
  订单号: string | null
  日期: string | null
  部门名称: string | null
  业务员名称: string | null
  签审状态: string | null
  提交: boolean | null
  完成: boolean | null
  lines: MljhLineDto[]
}

export type SaveMljhLineRequest = Partial<Omit<MljhLineDto, '序号'>> & { 序号?: string }

export interface SaveMljhRequest {
  订单号?: string
  日期?: string
  部门名称?: string
  业务员名称?: string
  lines: SaveMljhLineRequest[]
}

export const mljhApi = {
  list: (params: { page?: number; pageSize?: number; search?: string }) =>
    apiClient.get<PageResult<MljhListItem>>('/mljh', { params }).then((r) => r.data),
  get: (no: string) =>
    apiClient.get<MljhDetail>(`/mljh/${encodeURIComponent(no)}`).then((r) => r.data),
  nextNo: () =>
    apiClient.get<{ no: string }>('/mljh/next-no').then((r) => r.data.no),
  create: (data: SaveMljhRequest) =>
    apiClient.post<MljhDetail>('/mljh', data).then((r) => r.data),
  update: (no: string, data: SaveMljhRequest) =>
    apiClient.put<MljhDetail>(`/mljh/${encodeURIComponent(no)}`, data).then((r) => r.data),
  delete: (no: string) =>
    apiClient.delete(`/mljh/${encodeURIComponent(no)}`),
}
